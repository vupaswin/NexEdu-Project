<?php

session_start();

if (($_SERVER['REQUEST_METHOD'] ?? '') !== 'POST') {
    header('Location: apply.php');
    exit;
}

function cleanInput(string $value): string
{
    return trim(stripslashes($value));
}

function sanitizes(string $value): string
{
    return htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
}

$errors=[];
$job_ref=cleanInput($_POST['job_ref'] ?? '');
if (!preg_match('/^[A-Z]{2}[0-9]{3}$/',$job_ref)){
    $errors[] = 'Job reference must be 2 uppercase letters followed by 3 digits.';
}

$first_name=cleanInput($_POST['first_name'] ?? '');
if (!preg_match('/^[a-zA-ZÀ-ÖØ-öø-ÿĀ-ỹ\s]{1,20}$/u',$first_name)){
    $errors[]= 'The first name segment must only contain letters and 20 maximum.';
}

$last_name=cleanInput($_POST['last_name'] ?? '');
if (!preg_match('/^[a-zA-ZÀ-ÖØ-öø-ÿĀ-ỹ\s]{1,20}$/u',$last_name)){
    $errors[]= 'The last name segment must only contain letters and 20 maximum.';
}

$address=cleanInput($_POST['address'] ?? '');

$suburb=cleanInput($_POST['suburb'] ?? '');

$postcode=cleanInput($_POST['postcode'] ?? '');
if (!preg_match('/^[0-9]{4}$/',$postcode)){
    $errors[]='Post code only contains 4 digits without any word.';
}

$other_skills=cleanInput($_POST['other_skills'] ?? '');

$dob=$_POST['dob'] ?? '';

$email=cleanInput($_POST['email'] ?? '');

$phone=cleanInput($_POST['phone'] ?? '');
$phone=str_replace(' ','',$phone);
if (!preg_match('/^[0-9]{8,12}$/',$phone)){
    $errors[]='Phone number only contains from 8 to 12 digits.';
}

$gender=$_POST['gender'] ?? '';

$state=$_POST['state'] ?? '';
$allowed_states = [
    'TQ','LC','TN','PT','BN','HY','HP',
    'NB','QT','DN','QNG','GL','KH','LD',
    'DL','HCM','DNA','TNH','CT','VL','DT',
    'AG','CM','HN','HUE','LCH','DB','SL',
    'LS','QN','TH','NA','HT','CB'
];
if (!in_array($state, $allowed_states,true)){
    $errors[]="Please select a valid state/territory.";
}

$skills = $_POST['skills'] ?? [];
if (!is_array($skills)) {
    $skills = [];
}


if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    $errors[] = 'Please enter a valid email address.';
}

$date = DateTime::createFromFormat('!Y-m-d', $dob);
if (!$date || $date->format('Y-m-d') !== $dob) {
    $errors[] = 'Please enter a valid date of birth.';
}

$allowed_genders = ['Male', 'Female', 'non-binary', 'Prefer not to say'];
if (!in_array($gender, $allowed_genders, true)) {
    $errors[] = 'Please select a valid gender option.';
}

if ($address === '' || mb_strlen($address)>40) {
    $errors[] = 'Street address is required, it must contain less than 40 characters.';
}

if ($suburb === ''|| mb_strlen($suburb)>40) {
    $errors[] = 'Suburb is required, it must contain less than 40 characters.';
}

$allowed_skills = [
    'HTML5',
    'CSS3 Grid/Flexbox',
    'Accessibility/WCAG',
    'UI/UX Research'
];

$skills = $_POST['skills'] ?? [];

if (!is_array($skills)) {
    $errors[] = 'Invalid skill selection.';
    $skills = [];
} else {
    foreach ($skills as $skill) {
        if (!is_string($skill) || !in_array($skill, $allowed_skills, true)) {
            $errors[] = 'Invalid skill selection.';
            $skills = [];
            break;
        }
    }
}

$skills = array_values(array_unique($skills));

if ($skills === []) {
    $errors[] = 'Please select at least one skill.';
}

require_once __DIR__ . '/settings.php';

if (preg_match('/^[A-Z]{2}[0-9]{3}$/', $job_ref)) {
    $jobCheck = $conn->prepare(
        'SELECT job_ref FROM jobs WHERE job_ref = ?'
    );

    if (!$jobCheck) {
        die('Could not check the job reference.');
    }

    $jobCheck->bind_param('s', $job_ref);
    $jobCheck->execute();
    $jobCheck->store_result();

    if ($jobCheck->num_rows === 0) {
        $errors[] = 'That job reference does not exist. Please choose an available job.';
    }

    $jobCheck->close();
}

if (!empty($errors)) {
    $_SESSION['apply_errors'] = $errors;
    $_SESSION['apply_old'] = [
        'job_ref' => $job_ref,
        'first_name' => $first_name,
        'last_name' => $last_name,
        'dob' => $dob,
        'email' => $email,
        'phone' => $phone,
        'gender' => $gender,
        'address' => $address,
        'suburb' => $suburb,
        'state' => $state,
        'postcode' => $postcode,
        'skills' => $skills,
        'other_skills' => $other_skills
    ];

    include __DIR__ . '/modules/header.inc';
    include __DIR__ . '/modules/nav.inc';
    ?>
    <main id="main-content" class="container">
        <div class="card" role="alert">
        <h1>Please fix these issues</h1>
        <ol>
            <?php foreach ($errors as $error): ?>
                <li><?= sanitizes($error) ?></li>
            <?php endforeach; ?>
        </ol>
        <p><a href="apply.php">Return to the application form</a></p>
        </div>
    </main>
    <?php
    include __DIR__ . '/modules/footer.inc';
    ?>
    </body>
    </html>
    <?php
    exit;
}

$createEoiSql = "
CREATE TABLE IF NOT EXISTS eoi (
    EOInumber INT NOT NULL AUTO_INCREMENT,
    job_ref VARCHAR(5) NOT NULL,
    first_name VARCHAR(20) NOT NULL,
    last_name VARCHAR(20) NOT NULL,
    dob DATE NOT NULL,
    gender VARCHAR(20) NOT NULL,
    address VARCHAR(40) NOT NULL,
    suburb VARCHAR(40) NOT NULL,
    state VARCHAR(3) NOT NULL,
    postcode VARCHAR(4) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    other_skills TEXT DEFAULT NULL,
    status ENUM('New', 'Current', 'Final') DEFAULT 'New',
    eoi_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (EOInumber),
    CONSTRAINT fk_eoi_job
    FOREIGN KEY (job_ref) REFERENCES jobs(job_ref)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
";

if (!$conn->query($createEoiSql)) {
    die('Could not prepare the application table.');
}

$createEoiSkillsSql = "
CREATE TABLE IF NOT EXISTS eoi_skills (
    EOInumber INT NOT NULL,
    skill_id INT NOT NULL,
    PRIMARY KEY (EOInumber, skill_id),
    KEY skill_id (skill_id),
    CONSTRAINT eoi_skills_ibfk_1 FOREIGN KEY (EOInumber) REFERENCES eoi (EOInumber) ON DELETE CASCADE,
    CONSTRAINT eoi_skills_ibfk_2 FOREIGN KEY (skill_id) REFERENCES skills (skill_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
";

if (!$conn->query($createEoiSkillsSql)) {
    die('Could not prepare the application skills table.');
}

mysqli_begin_transaction($conn);

$sql = 'INSERT INTO eoi (
    job_ref, first_name, last_name, dob, gender, address, suburb, state,
    postcode, email, phone, other_skills
) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)';

$stmt=$conn -> prepare($sql);

if (!$stmt){
    mysqli_rollback($conn);
    die('Cannot prepare the application insert.');
}

$stmt->bind_param(
    'ssssssssssss',
    $job_ref,
    $first_name,
    $last_name,
    $dob,
    $gender,
    $address,
    $suburb,
    $state,
    $postcode,
    $email,
    $phone,
    $other_skills
);

if (!$stmt->execute()) {
    mysqli_rollback($conn);
    $stmt->close();
    die('Could not save the application. Please try again later.');
}

$eoi_number = $conn->insert_id;

$link_skill = $conn->prepare(
    'INSERT INTO eoi_skills (EOInumber, skill_id)
     SELECT ?, skill_id FROM skills WHERE skill_name = ?'
);

if (!$link_skill) {
    mysqli_rollback($conn);
    die('Could not prepare skill links.');
}

foreach ($skills as $skill_name) {
    if (!is_string($skill_name)) {
        continue;
    }

    $link_skill->bind_param('is', $eoi_number, $skill_name);
        if (!$link_skill->execute() || $link_skill->affected_rows !== 1) {
        $link_skill->close();
        $stmt->close();
        mysqli_rollback($conn);
        die('Could not save a selected skill.');
}
}

mysqli_commit($conn);

$link_skill->close();

$stmt->close();
?>
<?php include('modules/header.inc'); ?>
<?php include('modules/nav.inc'); ?>
    <main id="main-content" class="container">
        <div class="card" role="alert">
            <h1>Application received</h1>
            <h2>Your EOI number is #<u><?= (int) $eoi_number ?>.</u></h2>
            <p><a href="apply.php">Return to the application form</a></p>
        </div>
    </main>
<?php include('modules/footer.inc'); ?>
</body>
</html>