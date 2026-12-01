<?php

session_start();

if (($_SERVER['REQUEST_METHOD'] ?? '') !== 'POST') {
    header('Location: apply.php');
    exit;
}

    function sanitizes(string $value): string
    {
        return htmlspecialchars(
            trim(stripslashes($value)),
            ENT_QUOTES,
            'UTF-8'
        );
    }

$errors=[];
$job_ref=sanitizes($_POST['job_ref'] ?? '');
if (!preg_match('/^[A-Z]{2}[0-9]{3}$/',$job_ref)){
    $errors[] = 'Job reference must be 2 uppercase letters followed by 3 digits.';
}

$first_name=sanitizes($_POST['first_name'] ?? '');
if (!preg_match('/^[a-zA-ZÀ-ÖØ-öø-ÿĀ-ỹ\s]{1,20}$/u',$first_name)){
    $errors[]= 'The first name segment must only contain letters and 20 maximum.';
}

$last_name=sanitizes($_POST['last_name'] ?? '');
if (!preg_match('/^[a-zA-ZÀ-ÖØ-öø-ÿĀ-ỹ\s]{1,20}$/u',$last_name)){
    $errors[]= 'The last name segment must only contain letters and 20 maximum.';
}

$address=sanitizes($_POST['address'] ?? '');

$suburb=sanitizes($_POST['suburb'] ?? '');

$postcode=sanitizes($_POST['postcode'] ?? '');
if (!preg_match('/^[0-9]{4}$/',$postcode)){
    $errors[]='Post code only contains 4 digits without any word.';
}

$other_skills=sanitizes($_POST['other_skills'] ?? '');

$dob=$_POST['dob'] ?? '';

$email=sanitizes($_POST['email'] ?? '');

$phone=sanitizes($_POST['phone'] ?? '');
if (!preg_match('/^[0-9]{8,12}$/',$phone)){
    $errors[]='Phone number only contains from 8 to 12 digits.';
}

$gender=$_POST['gender'] ?? '';

$state=$_POST['state'] ?? '';
$allowed_states=['VIC', 'NSW', 'QLD', 'NT', 'WA', 'SA', 'TAS', 'ACT'];
if (!in_array($state, $allowed_states,true)){
    $errors[]="please select a valid state/territory.";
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

if ($address === '') {
    $errors[] = 'Street address is required.';
}

if ($suburb === '') {
    $errors[] = 'Suburb is required.';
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

if (!empty($errors)){

    echo '<h1>Please fix these issues</h1>';
    echo '<ul>';

    foreach ($errors as $error) {
        echo '<li>' . htmlspecialchars($error, ENT_QUOTES, 'UTF-8') . '</li>';
    }

    echo '</ul>';
    echo '<p><a href="apply.php">Return to the application form</a></p>';
    exit;
}

require_once ('settings.php');

$sql = 'INSERT INTO eoi (
    job_ref, first_name, last_name, dob, gender, address, suburb, state,
    postcode, email, phone, other_skills
) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)';

$stmt=$conn -> prepare($sql);

if (!$stmt){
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
    $stmt->close();
    die('Could not save the application. Please try again later.');
}

$eoi_number = $conn->insert_id;

$link_skill = $conn->prepare(
    'INSERT INTO eoi_skills (EOInumber, skill_id)
     SELECT ?, skill_id FROM skills WHERE skill_name = ?'
);

if (!$link_skill) {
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
        die('Could not save a selected skill.');
}
}

$link_skill->close();

$stmt->close();
?>
<?php include('modules/header.inc'); ?>
<?php include('modules/nav.inc'); ?>
    <main>
        <h1>Application received</h1>
        <p>Your EOI number is #<?= (int) $eoi_number ?>.</p>
        <p><a href="apply.php">Return to the application form</a></p>
    </main>
<?php include('modules/footer.inc'); ?>
