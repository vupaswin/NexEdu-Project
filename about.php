<?php
    include 'settings.php';

    $sql = "
        SELECT
            a.member_id,
            a.student_id,
            a.full_name,
            
            a.dream_role,
            a.coding_snack,
            a.hometown,

            p1.role AS part1_role,
            p1.work_description AS part1_work,

            p2.role AS part2_role,
            p2.work_description AS part2_work
            
            

        FROM about AS a

        LEFT JOIN member_contributions AS p1
            ON a.member_id = p1.member_id
            AND p1.project_part = 'Part 1'

        LEFT JOIN member_contributions AS p2
            ON a.member_id = p2.member_id
            AND p2.project_part = 'Part 2'

        

        
        
        ORDER BY a.member_id ASC;
    ";


    $result = mysqli_query($conn, $sql);
    if (!$result) {
      die("Cannot load members");
    }
    // Load all member quotes
    $quote_sql = "
        SELECT member_id, language_code, quote_text
        FROM member_quotes
    ";
    $quote_result = mysqli_query($conn, $quote_sql);

    if (!$quote_result) {
      die("Cannot load member quotes");
    }

    $member_quotes = [];

    while ($quote = mysqli_fetch_assoc($quote_result)) {
      $member_quotes[$quote["member_id"]][] = $quote;
    }
    include('modules/header.inc');
    include('modules/nav.inc');
    ?>

    <!-- 2. MAIN CONTENT AREA -->
    <main id="main-content" class="container">

      <!-- Page Header -->
      <div class="section-header">

        <h1>Meet Our Team</h1>
        <p>
          We are Group 03, collaborating to engineer high-standard accessible web solutions and resilient digital learning experiences.
        </p>
      </div>

      <!-- SECTION 1: GROUP & COURSE INFORMATION (NESTED LIST REQUIREMENT) -->
      <section class="card">
        <h2>Group &amp; Tutorial Laboratory Information</h2>
        <p>Our core team operates under the following laboratory session schedule and campus location:</p>

        <!-- Mandatory Rubric Requirement: Nested List (<ul> inside <ul>) -->
        <ul class="nested-list">
          <li>
            Team &amp; Institutional Affiliation:
            <ul>
              <li><strong>Group Name:</strong> NextGen Tech (Group 03)</li>
              <li><strong>Institution:</strong> Swinburne Vietnam (Swinburne University of Technology)</li>
              <li><strong>Campus:</strong> Can Tho Campus (Ninh Kieu District, Can Tho City)</li>
            </ul>
          </li>
          <li>
            Tutorial Laboratory Schedule:
            <ul>
              <li><strong>Tutorial Session:</strong> Wednesday 08:00 AM - 12:00 PM ICT (UTC+7)</li>
              <li><strong>Laboratory Venue:</strong> Melbourne (Building Delta FPT)</li>
              <li><strong>Head Instructor:</strong> Mr. Wilson Doan</li>
            </ul>
          </li>
        </ul>
      </section>

      <!-- SECTION 2: GROUP PHOTO (<figure> & <figcaption> REQUIREMENT) -->
      <section>
        <h2>Development Team Portrait</h2>

        <!-- Mandatory Rubric Feature: <figure> with <figcaption> (Under 300KB) -->
        <figure>
          <img src="images/group_studying.jpg" alt="Group photo of our four team members" width="1080" height="604">
          <figcaption>
            Figure 1.1: NextGen Tech Project Team (Right to Left: Anh Quan Nguyen, Anh Vu Pham, Nguyen Cao Minh Tat, and Ho Kim Hoan Nguyen) collaborating at the Can Tho cafe.
          </figcaption>
        </figure>
      </section>

      <!-- SECTION 3: TEAM MEMBER CONTRIBUTIONS & QUOTES (DEFINITION LIST) -->
      <section>
        <h2>Team Member Profiles &amp; Contributions</h2>
        <p>Individual specializations, key platform contributions, and perspectives from each team member.</p>

        <!-- Mandatory Rubric Requirement: Definition List (<dl>, <dt>, <dd>) -->
        <dl>

          <?php
          while ($member = mysqli_fetch_assoc($result)) {
          ?>

            <div class="card">
              <dt>
                <span>
                  <?php echo htmlspecialchars($member["full_name"]); ?>

                </span>
                <span class="student_id">
                  ID: <?php echo htmlspecialchars($member["student_id"]); ?>
                </span>
              </dt>
              <dd class="role">
                <span>
                  <?php echo htmlspecialchars($member["part1_role"]); ?>

                </span>
                <span>
                  <?php echo htmlspecialchars($member["part2_role"]); ?>
                </span>
              </dd>

              <dd>
                <strong>Part 1 Contributions:</strong>
                <?php echo htmlspecialchars($member["part1_work"]); ?>
              </dd>

              <dd>
                <strong>Part 2 Contributions:</strong>
                <?php echo htmlspecialchars($member["part2_work"]); ?>
              </dd>
              <dd class="blockquote">
                 <?php
            if (isset($member_quotes[$member["member_id"]])) {

              // Display original quotes first
              foreach ($member_quotes[$member["member_id"]] as $quote) {

                if ($quote["language_code"] != 'en') {
            ?>

                  <blockquote>
                    "<?php echo htmlspecialchars($quote["quote_text"]); ?>"
                  </blockquote>

            <?php
                }
              }

              // Display English translation
              foreach ($member_quotes[$member["member_id"]] as $quote) {

                if ($quote["language_code"] == 'en') {
            ?>

                  <p>
                    <strong>
                      Translation:
                    </strong>

                    <?php echo htmlspecialchars($quote["quote_text"]); ?>
                  </p>

            <?php
                }
              }
            }
            ?>
              </dd>



            </div>
          <?php
          }

          ?>

        </dl>
      </section>

      <!-- SECTION 4: FUN FACTS TABLE (WITH CAPTION & HOVER HIGHLIGHT) -->
      <section>
        <h2>Team Perspectives &amp; Fun Facts</h2>
        <p>A glimpse into the diverse personalities, career goals, and cultural roots of our development team.</p>

        <div class="table-wrap">
          <table>
            <caption>Table 2.1: NexEdu Core Development Team - Passions, Fuel &amp; Origins</caption>
            <thead>
              <tr>
                <th scope="col">Team Member</th>
                <th scope="col">Dream Tech Role</th>
                <th scope="col">Go-to Coding Fuel / Snack</th>
                <th scope="col">Hometown &amp; Country</th>
              </tr>
            </thead>
            <tbody>
              <?php
              if (mysqli_num_rows($result) > 0) {
                mysqli_data_seek($result, 0);
                while ($member = mysqli_fetch_assoc($result)) {
              ?>
                  <tr>
                    <th scope="row">
                      <?php echo htmlspecialchars($member["full_name"]); ?>
                    </th>

                    <td>
                      <?php echo htmlspecialchars($member["dream_role"]); ?>
                    </td>

                    <td>
                      <?php echo htmlspecialchars($member["coding_snack"]); ?>
                    </td>

                    <td>
                      <?php echo htmlspecialchars($member["hometown"]); ?>
                    </td>
                  </tr>

              <?php
                }
              } else {
                echo '<tr>
                          <td colspan="4">
                            Error: No member found in the database.
                          </td>
                        </tr>';
              }

              ?>
            </tbody>
            <tfoot>
              <tr>
                <td colspan="4">
                  <strong>Collective Superpower:</strong> Cross-cultural empathy, relentless accessibility testing, and semantic precision.
                </td>
              </tr>
            </tfoot>
          </table>
        </div>
      </section>

      <!-- Inline CSS Requirement: One intentional inline style on about.html -->
      <div class="card" style="border-bottom: 4px solid #0071e3;">
        <h2>Collaboration &amp; Code Quality Standards</h2>
        <p>
          Our team enforces strict code review benchmarks, semantic HTML5 structure, accessible keyboard navigation, and clean CSS styling across all platforms.
        </p>
      </div>

    </main>
    <?php
    mysqli_close($conn);
    include('modules/footer.inc');
    ?>


    </body>

    </html>