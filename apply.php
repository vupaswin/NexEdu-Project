<?php

session_start();

$jobRefPrefill = '';
$queryJob = $_GET['job'] ?? '';

$applyErrors = $_SESSION['apply_errors'] ?? [];
$old = $_SESSION['apply_old'] ?? [];

unset($_SESSION['apply_errors'], $_SESSION['apply_old']);

function h(mixed $value): string
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

if (is_string($queryJob) && preg_match('/^[A-Z]{2}[0-9]{3}$/', $queryJob)) {
    $jobRefPrefill = $queryJob;
}

$jobRefValue = $old['job_ref'] ?? $jobRefPrefill;

$oldskills=$old['skills'] ?? [] ? $old['skills'] : [];

if (!is_array($oldskills)){
  $oldskills=[];
}

include('modules/header.inc');
include('modules/nav.inc');
?>

  <!-- 2. MAIN CONTENT AREA (APPLICATION FORM) -->
  <main id="main-content" class="container">
    <?php if (!empty($applyErrors)): ?>
      <div class="card" role="alert">
        <h2>Please fix these issues</h2>
        <ol>
            <?php foreach ($applyErrors as $error): ?>
                <li><?= h($error) ?></li>
            <?php endforeach; ?>
            </ol>
      </div>
    <?php endif; ?>

    <div class="section-header">
      <h1>Candidate Application Form</h1>
      <p>
        Complete the following verified submission form to register your candidacy. All fields are mandatory except where explicitly indicated as optional.
      </p>
    </div>

    <!-- Changed to process_eoi.php -->
    <form method="post" action="process_eoi.php" class="card" novalidate>

    <!-- FIELDSET 1: POSITION DETAILS -->
      <fieldset>
        <legend>1. Position Requisition Details</legend>
        <div class="form-group">
          <label for="job_ref">
            Job Reference Number *
            <span class="hint">Exactly 5 alphanumeric characters and the first 2 letters must be uppercase (e.g. ED101, UX204)</span>
          </label>
          <input
            type="text"
            id="job_ref"
            name="job_ref"
            pattern="[A-Z]{2}\d{3}"
            title="2 uppercase letters followed by 3 digits (e.g. ED101 or UX204)"
            value="<?= h($jobRefValue) ?>"
            maxlength="5"
            placeholder="e.g. ED101"
            required
          >
        </div>
      </fieldset>

      <!-- FIELDSET 2: PERSONAL IDENTITY & CONTACT -->
      <fieldset>
        <legend>2. Personal Identity &amp; Demographics</legend>

        <div class="form-row">
          <div class="form-group">
            <label for="first_name">
              First Name * <span class="hint">(Max 20 alpha characters)</span>
            </label>
            <input
              type="text"
              id="first_name"
              name="first_name"
              maxlength="20"
              pattern="(?=.*[a-zA-ZÀ-ÖØ-öø-ÿĀ-ỹ])[a-zA-ZÀ-ÖØ-öø-ÿĀ-ỹ\s]{1,20}"
              title="Alphabet characters only (up to 20 characters)"
              placeholder="e.g. Alexander"
              required
              value="<?= h($old['first_name'] ?? '') ?>"
          >
          </div>

          <div class="form-group">
            <label for="last_name">
              Last Name * <span class="hint">(Max 20 alpha characters)</span>
            </label>
            <input
              type="text"
              id="last_name"
              name="last_name"
              maxlength="20"
              pattern="(?=.*[a-zA-ZÀ-ÖØ-öø-ÿĀ-ỹ])[a-zA-ZÀ-ÖØ-öø-ÿĀ-ỹ\s]{1,20}"
              title="Alphabet characters only (up to 20 characters)"
              placeholder="e.g. Mercer"
              required
              value="<?= h($old['last_name'] ?? '') ?>"
            >
          </div>
        </div>

        <div class="form-row">
          <div class="form-group">
            <label for="dob">
              Date of Birth * <span class="hint">(dd/mm/yyyy)</span>
            </label>
            <input
            type="date" 
            id="dob" 
            name="dob" 
            required
            value="<?= h($old['dob'] ?? '') ?>"
            >
          </div>

          <div class="form-group">
            <label for="email">
              Email Address * <span class="hint">(Standard email format)</span>
            </label>
            <input
              type="email"
              id="email"
              name="email"
              placeholder="alexander.mercer@example.com"
              required
              value="<?= h($old['email'] ?? '') ?>"
            >
          </div>
        </div>

        <div class="form-row">
          <div class="form-group">
            <label for="phone">
              Contact Phone Number * <span class="hint">(8 to 12 digits or spaces)</span>
            </label>
            <input
              type="tel"
              id="phone"
              name="phone"
              pattern="([0-9 ]{8,12})"
              title="Enter 8 to 12 digits or spaces"
              placeholder="0412 345 678"
              required
              value="<?=h($old['phone'] ?? '')?>"
            >
          </div>

          <!-- Gender Radio Button Sub-Fieldset -->
          <div class="form-group">
            <fieldset>
              <legend>Gender Identity *</legend>
              <label class="choice-label" for="gender_male">
                <input type="radio" id="gender_male" name="gender" value="Male" required
                <?= (($old['gender'] ?? '') === 'Male') ? 'checked' : '' ?>> Male
              </label>

              <label class="choice-label" for="gender_female">
                <input type="radio" id="gender_female" name="gender" value="Female" required
                <?= (($old['gender'] ?? '') === 'Female') ? 'checked' : '' ?>> Female
              </label>

              <label class="choice-label" for="non_binary">
                <input type="radio" id="non_binary" name="gender" value="non-binary" required
                <?= (($old['gender'] ?? '') === 'non-binary') ? 'checked' : '' ?>> Non-binary
              </label>

              <label class="choice-label" for="gender_other">
                <input type="radio" id="gender_other" name="gender" value="Prefer not to say" required
                <?= (($old['gender'] ?? '') === 'Prefer not to say') ? 'checked' : '' ?>> Prefer not to say
              </label>
            </fieldset>
          </div>
        </div>
      </fieldset>

      <!-- FIELDSET 3: RESIDENTIAL ADDRESS -->
      <fieldset>
        <legend>3. Residential Address</legend>

        <div class="form-group">
          <label for="address">
            Street Address * <span class="hint">(Maximum 40 characters)</span>
          </label>
          <input
            type="text"
            id="address"
            name="address"
            maxlength="40"
            placeholder="e.g. 42 Innovation Way, Apartment 3B"
            required
            value="<?= h($old['address'] ?? '') ?>"
          >
        </div>

        <div class="form-row">
          <div class="form-group">
            <label for="suburb">
              Suburb / Town * <span class="hint">(Maximum 40 characters)</span>
            </label>
            <input
              type="text"
              id="suburb"
              name="suburb"
              maxlength="40"
              placeholder="e.g. My An"
              required
              value="<?= h($old['suburb'] ?? '') ?>"
            >
          </div>

          <div class="form-group">
            <label for="state">
              Province / City Code * <span class="hint">(Vietnam province/city code, e.g. CT, HCM, HN)</span>
            </label>
            <input
              type="text"
              id="state"
              name="state"
              maxlength="3"
              pattern="[A-Z]{2,3}"
              required
              placeholder="e.g. CT, HCM, HN"
              value="<?= h($old['state'] ?? '') ?>"
            >
          </div>

          <div class="form-group">
            <label for="postcode">
              Postcode * <span class="hint">(Exactly 4 digits)</span>
            </label>
            <input
              type="text"
              id="postcode"
              name="postcode"
              pattern="\d{4}"
              title="Postcode must be exactly 4 digits"
              maxlength="4"
              placeholder="3122"
              required
              value="<?= h($old['postcode'] ?? '') ?>"
            >
          </div>
        </div>
      </fieldset>

      <!-- FIELDSET 4: TECHNICAL SKILLS & PROFICIENCIES -->
      <fieldset>
        <legend>4. Technical Competencies &amp; Experience</legend>

        <fieldset class="form-group">
          <legend>
            Core Competency Checkbox Group *
            <span class="hint">(Select all that apply)</span>
          </legend>
          <label class="choice-label" for="skill_html5">
            <input type="checkbox" id="skill_html5" name="skills[]" value="HTML5"
            <?= in_array('HTML5',$oldskills,true)? 'checked':'' ?> > HTML5 Semantic Architecture
          </label>

          <label class="choice-label" for="skill_css3">
            <input type="checkbox" id="skill_css3" name="skills[]" value="CSS3 Grid/Flexbox"
            <?= in_array('CSS3 Grid/Flexbox',$oldskills,true)? 'checked':'' ?> > CSS3 Grid / Flexbox Layouts
          </label>

          <label class="choice-label" for="skill_wcag">
            <input type="checkbox" id="skill_wcag" name="skills[]" value="Accessibility/WCAG"
            <?= in_array('Accessibility/WCAG',$oldskills,true)? 'checked':'' ?> > Accessibility / WCAG 2.1 AA
          </label>

          <label class="choice-label" for="skill_uiux">
            <input type="checkbox" id="skill_uiux" name="skills[]" value="UI/UX Research"
            <?= in_array('UI/UX Research',$oldskills,true)? 'checked':'' ?>> UI/UX Pedagogical Research
          </label>
        </fieldset>

        <!-- The ONLY Optional Field as Mandated by Specifications -->
        <div class="form-group">
          <label for="other_skills">
            Other Relevant Skills, Tooling &amp; Certifications <span class="hint">(Optional)</span>
          </label>
          <textarea
            id="other_skills"
            name="other_skills"
            rows="4"
            placeholder="Detail additional competencies (e.g. Golang, Kubernetes, Docker, Figma design systems, CPACC accessibility certification)..."
          ><?= h($old['other_skills'] ?? '')  ?></textarea>
        </div>
      </fieldset>

      <!-- Form Actions & Submission Buttons -->
      <div>
        <button type="submit" class="btn">Submit Application</button>
        <button type="reset" class="btn btn-outline">Reset Form</button>
      </div>

    </form>

    <!-- Inline CSS Requirement: One intentional inline style on apply.html -->
    <div class="card" style="border-left: 4px solid #0071e3;">
      <h2>Privacy &amp; Data Use Notice</h2>
      <p>
        The information you provide is used strictly to evaluate your candidacy for the selected position:
      </p>
      <ul>
        <li><strong>Date of Birth:</strong> Used solely to verify legal working-age eligibility.</li>
        <li><strong>Gender Identity:</strong> Collected for anonymized equal-opportunity diversity reporting (you may select <em>Prefer not to say</em>).</li>
        <li><strong>Residential Address:</strong> Used to confirm regional eligibility, hybrid campus proximity, and official employment correspondence.</li>
      </ul>
    </div>

  </main>

  <!-- 3. SITE FOOTER (SHARED ACROSS ALL PAGES) -->
<?php include ('modules/footer.inc'); ?>

</body>

</html>