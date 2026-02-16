library(shiny)
library(bslib)
library(tidyverse)
library(bsicons)
library(thematic)

# Define UI for application that draws a histogram
ui <- page_sidebar(
    title = "Body Mass Index & Risk Assesment",
    # theme = bs_theme(version = 5, bootswatch = "materia"),
    theme = bs_theme(version = 5, bootswatch = "materia"),

    sidebar = sidebar(
        open = T,


        input_dark_mode(id = "dark"),

        accordion(
            open = F,
            multiple = F,
            accordion_panel(
                title = "Weight Input",
                icon = bsicons::bs_icon("menu-app"),
                value = "weight_panel",

                numericInput(
                    "weight",
                    "Enter Weight",
                    value = 0,
                    min =0
                ),

                radioButtons(
                    "weight_unit",
                    "unit Measure",
                    choices = c("Grams", "Kilograms"),
                    selected = "Kilograms",
                    inline = TRUE
                )

            ),

            accordion_panel(
                title = "Height Input",
                icon = bsicons::bs_icon("file-ruled"),
                value = "Height_panel",
                numericInput(
                    "height",
                    "Enter Height",
                    value = 0,
                    min = 0

                ),

            radioButtons(
                "height_unit",
                "Unit Measure",
                choices = c("Centimetres", "Metres"),
                selected = "Metres",
                inline = TRUE
            )



            )
        ),


        # radioButtons(
        #     "sex",
        #     "Gender",
        #     choices = c("Male", "Female"),
        #     inline = TRUE  # Makes them appear side-by-side like a toggle
        # ),


        actionButton(
            "run",
            "Calculate BMI"
        )

    ),




    layout_columns(
        # value_box(
        #     max_height = 120,
        #     title = "Body Mass Index",
        #     value = textOutput("bmi"),
        #     showcase = bs_icon("person-lines-fill"),
        #     theme = "primary"
        #
        # ),
        # value_box(
        #     max_height = 120,
        #     title = "Status",
        #     value = textOutput("bmi_status"),
        #     showcase = bs_icon("speedometer2"),
        #     theme = uiOutput("status_box")  # Dynamic theme
        # ),
        #
        # value_box(
        #     max_height = 120,
        #     title = "Overall Risk",
        #     value = textOutput("health_risk"),
        #     showcase = bs_icon("exclamation-diamond"),
        #     theme = uiOutput("risk_box")  # Dynamic theme
        # )

        uiOutput("bmi_box"),
        uiOutput("status_box"),
        uiOutput("risk_box")
    ),

    layout_columns(
        navset_card_tab(
            nav_panel(
                "BMI & Health Guidelines",
                HTML('
            <style>
                .bmi-accordion-container {
                    font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
                    max-width: 100%;
                    margin: 0 auto;
                }

                .bmi-accordion-item {
                    background: #ffffff;
                    border: 1px solid #d1d5db;
                    border-radius: 8px;
                    margin-bottom: 10px;
                    overflow: hidden;
                }

                .bmi-accordion-header {
                    background: #f3f4f6;
                    color: #374151;
                    padding: 14px 18px;
                    cursor: pointer;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    font-weight: 500;
                    font-size: 15px;
                    transition: background-color 0.2s ease;
                    user-select: none;
                    border-bottom: 1px solid #e5e7eb;
                }

                .bmi-accordion-header:hover {
                    background: #e5e7eb;
                }

                .bmi-accordion-header.active {
                    background: #e5e7eb;
                }

                .bmi-accordion-icon {
                    font-size: 12px;
                    transition: transform 0.3s ease;
                    color: #6b7280;
                }

                .bmi-accordion-header.active .bmi-accordion-icon {
                    transform: rotate(180deg);
                }

                .bmi-accordion-content {
                    max-height: 0;
                    overflow: hidden;
                    transition: max-height 0.4s ease, padding 0.4s ease;
                    background: #ffffff;
                    padding: 0 18px;
                }

                .bmi-accordion-content.active {
                    max-height: 2500px;
                    padding: 18px;
                }

                .bmi-accordion-content h3 {
                    color: #111827;
                    font-size: 16px;
                    font-weight: 600;
                    margin-top: 16px;
                    margin-bottom: 10px;
                    padding-bottom: 6px;
                    border-bottom: 1px solid #e5e7eb;
                }

                .bmi-accordion-content h4 {
                    color: #374151;
                    font-size: 15px;
                    font-weight: 600;
                    margin-top: 14px;
                    margin-bottom: 8px;
                }

                .bmi-accordion-content p {
                    color: #4b5563;
                    line-height: 1.6;
                    margin-bottom: 12px;
                    font-size: 14px;
                }

                .bmi-accordion-content ul {
                    color: #4b5563;
                    line-height: 1.7;
                    margin-left: 18px;
                    margin-bottom: 12px;
                    font-size: 14px;
                }

                .bmi-accordion-content li {
                    margin-bottom: 6px;
                }

                .bmi-accordion-content strong {
                    color: #1f2937;
                    font-weight: 600;
                }

                .bmi-table {
                    width: 100%;
                    border-collapse: collapse;
                    margin: 16px 0;
                    font-size: 14px;
                    border: 1px solid #e5e7eb;
                }

                .bmi-table thead {
                    background: #f9fafb;
                }

                .bmi-table th {
                    padding: 10px 12px;
                    text-align: left;
                    font-weight: 600;
                    font-size: 13px;
                    color: #374151;
                    border-bottom: 2px solid #e5e7eb;
                }

                .bmi-table td {
                    padding: 10px 12px;
                    border-bottom: 1px solid #f3f4f6;
                    color: #4b5563;
                }

                .bmi-table tbody tr:hover {
                    background-color: #fafbfc;
                }

                .bmi-table tbody tr:last-child td {
                    border-bottom: none;
                }

                .bmi-formula-box {
                    background: #f9fafb;
                    border: 1px solid #e5e7eb;
                    padding: 12px 16px;
                    border-radius: 6px;
                    text-align: center;
                    font-size: 15px;
                    font-weight: 500;
                    margin: 14px 0;
                    color: #1f2937;
                }

                .bmi-info-box {
                    background: #f9fafb;
                    border-left: 3px solid #9ca3af;
                    padding: 12px 16px;
                    margin: 14px 0;
                    border-radius: 4px;
                    font-size: 14px;
                    color: #4b5563;
                }

                .bmi-note-text {
                    font-size: 13px;
                    color: #6b7280;
                    font-style: italic;
                    margin-top: 14px;
                    padding: 10px 14px;
                    background: #f9fafb;
                    border-radius: 6px;
                    border-left: 3px solid #d1d5db;
                }

                .bmi-accordion-content hr {
                    border: none;
                    border-top: 1px solid #e5e7eb;
                    margin: 18px 0;
                }
            </style>

            <div class="bmi-accordion-container">
                <div class="bmi-accordion-item">
                    <div class="bmi-accordion-header" onclick="toggleBMIAccordion(this)">
                        <span>What is BMI?</span>
                        <span class="bmi-accordion-icon">▼</span>
                    </div>
                    <div class="bmi-accordion-content">
                        <p>Body Mass Index (BMI) is a measure of body weight relative to height, calculated as:</p>

                        <div class="bmi-formula-box">
                            BMI = weight (kg) / height² (m²)
                        </div>

                        <p>BMI is a screening tool used to assess weight status and identify potential health risks associated with being underweight, overweight, or obese. While it is a useful population-level measure, it should be considered alongside other health factors for individual assessment.</p>

                        <div class="bmi-info-box">
                            <strong>Note:</strong> BMI does not directly measure body fat or muscle mass, so it may not accurately reflect health status for athletes, older adults, or certain ethnic groups.
                        </div>
                    </div>
                </div>

                <div class="bmi-accordion-item">
                    <div class="bmi-accordion-header" onclick="toggleBMIAccordion(this)">
                        <span>WHO BMI Classification</span>
                        <span class="bmi-accordion-icon">▼</span>
                    </div>
                    <div class="bmi-accordion-content">
                        <h3>Adults (18+ years)</h3>

                        <table class="bmi-table">
                            <thead>
                                <tr>
                                    <th>Category</th>
                                    <th>BMI (kg/m²)</th>
                                    <th>Health Risk</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td><strong>Underweight</strong></td>
                                    <td>&lt; 18.5</td>
                                    <td>Increased risk of malnutrition</td>
                                </tr>
                                <tr>
                                    <td><strong>Normal weight</strong></td>
                                    <td>18.5 - 24.9</td>
                                    <td>Lowest risk</td>
                                </tr>
                                <tr>
                                    <td><strong>Overweight</strong></td>
                                    <td>25.0 - 29.9</td>
                                    <td>Moderately increased risk</td>
                                </tr>
                                <tr>
                                    <td><strong>Obesity Class I</strong></td>
                                    <td>30.0 - 34.9</td>
                                    <td>Increased risk</td>
                                </tr>
                                <tr>
                                    <td><strong>Obesity Class II</strong></td>
                                    <td>35.0 - 39.9</td>
                                    <td>Severely increased risk</td>
                                </tr>
                                <tr>
                                    <td><strong>Obesity Class III</strong></td>
                                    <td>≥ 40.0</td>
                                    <td>Very severely increased risk</td>
                                </tr>
                            </tbody>
                        </table>

                        <h4>Special Considerations for Asian Populations</h4>
                        <p>WHO recommends lower cutoffs for Asian populations due to different body composition:</p>
                        <ul>
                            <li><strong>Overweight:</strong> BMI ≥ 23 kg/m²</li>
                            <li><strong>Obesity:</strong> BMI ≥ 25 kg/m²</li>
                        </ul>
                    </div>
                </div>

                <div class="bmi-accordion-item">
                    <div class="bmi-accordion-header" onclick="toggleBMIAccordion(this)">
                        <span>Hypertension Risk by BMI</span>
                        <span class="bmi-accordion-icon">▼</span>
                    </div>
                    <div class="bmi-accordion-content">
                        <p>Research shows significant increases in hypertension prevalence as BMI increases: approximately 45% in normal weight individuals, 67% in overweight, 79% in obesity class I-II, and up to 87% in obesity class III.</p>

                        <h3>Key Risk Factors</h3>

                        <ul>
                            <li>For every <strong>3 kg/m² increase in BMI</strong>, hypertension risk increases by <strong>50% in men</strong> and <strong>57% in women</strong></li>
                            <li>Obesity in young adulthood is strongly associated with developing hypertension, with <strong>more than 4 times the risk</strong></li>
                            <li>People with class III obesity have <strong>over 6 times the risk</strong> of hypertension compared to those with normal BMI</li>
                        </ul>

                        <h3>Blood Pressure Thresholds</h3>
                        <p>Hypertension is defined as:</p>
                        <ul>
                            <li><strong>European guidelines:</strong> Systolic BP ≥140 mmHg or Diastolic BP ≥90 mmHg</li>
                            <li><strong>American guidelines:</strong> Systolic BP ≥130 mmHg or Diastolic BP ≥80 mmHg</li>
                        </ul>

                        <div class="bmi-info-box">
                            <strong>Good News:</strong> Even modest weight reductions can significantly decrease blood pressure in hypertensive patients.
                        </div>
                    </div>
                </div>

                <div class="bmi-accordion-item">
                    <div class="bmi-accordion-header" onclick="toggleBMIAccordion(this)">
                        <span>WHO Prevention Guidelines</span>
                        <span class="bmi-accordion-icon">▼</span>
                    </div>
                    <div class="bmi-accordion-content">
                        <h3>Weight Management</h3>
                        <ul>
                            <li>Maintain healthy body weight (BMI 18.5-24.9 kg/m²)</li>
                            <li>Prevent weight gain through balanced nutrition and regular physical activity</li>
                            <li>Aim for gradual, sustainable weight loss if overweight or obese (0.5-1 kg per week)</li>
                        </ul>

                        <h3>Physical Activity</h3>
                        <ul>
                            <li><strong>Minimum:</strong> 150 minutes of moderate-intensity aerobic exercise per week</li>
                            <li><strong>Or:</strong> 75 minutes of vigorous-intensity aerobic exercise per week</li>
                            <li>Include muscle-strengthening activities at least 2 days per week</li>
                            <li>Reduce sedentary time throughout the day</li>
                        </ul>

                        <h3>Dietary Recommendations</h3>
                        <ul>
                            <li>Eat a balanced diet rich in fruits, vegetables, and whole grains</li>
                            <li><strong>Limit salt intake to less than 5 grams per day</strong></li>
                            <li>Reduce intake of saturated fats and trans fats</li>
                            <li>Limit sugar-sweetened beverages and processed foods</li>
                            <li>Choose lean proteins and healthy fats (nuts, fish, olive oil)</li>
                        </ul>

                        <h3>Lifestyle Modifications</h3>
                        <ul>
                            <li>Avoid tobacco use in all forms</li>
                            <li>Limit alcohol consumption (if consumed)</li>
                            <li>Manage stress through relaxation techniques</li>
                            <li>Ensure adequate sleep (7-9 hours per night)</li>
                            <li>Regular health check-ups and blood pressure monitoring</li>
                        </ul>

                        <hr>

                        <div class="bmi-note-text">
                            <strong>Disclaimer:</strong> BMI is a screening measure and should be considered alongside other health factors such as waist circumference, muscle mass, and overall health status. Consult your healthcare provider for personalized assessment and recommendations.
                        </div>
                    </div>
                </div>
            </div>

            <script>
                function toggleBMIAccordion(header) {
                    const content = header.nextElementSibling;
                    const isActive = header.classList.contains("active");

                    if (isActive) {
                        header.classList.remove("active");
                        content.classList.remove("active");
                    } else {
                        header.classList.add("active");
                        content.classList.add("active");
                    }
                }
            </script>
            ')
            ),

            nav_panel(
                "Developer Information",
                HTML('
            <style>
                .dev-container {
                    font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
                    max-width: 100%;
                    padding: 20px;
                }

                .dev-section {
                    background: var(--bs-card-bg, #ffffff);
                    border: 1px solid var(--bs-border-color, #d1d5db);
                    border-radius: 8px;
                    padding: 20px;
                    margin-bottom: 16px;
                }

                .dev-section h3 {
                    color: var(--bs-body-color, #111827);
                    font-size: 18px;
                    font-weight: 600;
                    margin-top: 0;
                    margin-bottom: 12px;
                    padding-bottom: 8px;
                    border-bottom: 2px solid var(--bs-border-color, #e5e7eb);
                }

                .dev-section h4 {
                    color: var(--bs-body-color, #374151);
                    font-size: 15px;
                    font-weight: 600;
                    margin-top: 14px;
                    margin-bottom: 8px;
                }

                .dev-section p {
                    color: var(--bs-body-color, #4b5563);
                    line-height: 1.6;
                    margin-bottom: 10px;
                    font-size: 14px;
                }

                .dev-info-row {
                    display: flex;
                    margin-bottom: 10px;
                    font-size: 14px;
                }

                .dev-info-label {
                    font-weight: 600;
                    color: var(--bs-body-color, #374151);
                    min-width: 140px;
                }

                .dev-info-value {
                    color: var(--bs-body-color, #4b5563);
                }

                .dev-contact-list {
                    list-style: none;
                    padding: 0;
                    margin: 10px 0;
                }

                .dev-contact-list li {
                    padding: 8px 0;
                    color: var(--bs-body-color, #4b5563);
                    font-size: 14px;
                }

                .dev-contact-list a {
                    color: #2563eb;
                    text-decoration: none;
                }

                .dev-contact-list a:hover {
                    text-decoration: underline;
                }

                .dev-tech-stack {
                    display: flex;
                    flex-wrap: wrap;
                    gap: 8px;
                    margin-top: 10px;
                }

                .dev-tech-badge {
                    background: var(--bs-secondary-bg, #f3f4f6);
                    border: 1px solid var(--bs-border-color, #d1d5db);
                    padding: 6px 12px;
                    border-radius: 6px;
                    font-size: 13px;
                    color: var(--bs-body-color, #374151);
                    font-weight: 500;
                }

                .dev-header {
                    text-align: center;
                    padding: 24px 0;
                    margin-bottom: 20px;
                }

                .dev-avatar {
                    font-size: 64px;
                    margin-bottom: 12px;
                }

                .dev-name {
                    font-size: 24px;
                    font-weight: 700;
                    color: var(--bs-body-color, #111827);
                    margin-bottom: 6px;
                }

                .dev-title {
                    font-size: 16px;
                    color: var(--bs-secondary-color, #6b7280);
                }
            </style>

            <div class="dev-container">
                <div class="dev-header">
                    <div class="dev-avatar">👤</div>
                    <div class="dev-name">Kabinga Chanda</div>
                    <div class="dev-title">Biostatistician & Epidemiologist</div>
                </div>

                <div class="dev-section">
                    <h3>About the Developer</h3>
                    <div class="dev-info-row">
                        <span class="dev-info-label">Name:</span>
                        <span class="dev-info-value">Kabinga Chanda</span>
                    </div>
                    <div class="dev-info-row">
                        <span class="dev-info-label">Specialization:</span>
                        <span class="dev-info-value">Biostatistics & Epidemiology</span>
                    </div>
                    <p style="margin-top: 14px;">
                        Dedicated to applying biostatistical methods and epidemiological principles to
                        create meaningful health applications that empower individuals to make informed
                        decisions about their wellbeing. Focused on developing evidence-based tools that
                        translate complex health data and research findings into accessible, user-friendly
                        interfaces for public health impact.
                    </p>
                </div>

                <div class="dev-section">
                    <h3>Contact Information</h3>
                    <ul class="dev-contact-list">
                        <li>📧 Email: <a href="mailto:kabingachanda16@gmail.com">kabingachanda16@gmail.com</a></li>
                        <li>🔗 LinkedIn: <a href="https://www.linkedin.com/in/kabinga-chanda" target="_blank">Kabinga Chanda</a></li>
                    </ul>
                </div>

                <div class="dev-section">
                    <h3>About This Application</h3>
                    <div class="dev-info-row">
                        <span class="dev-info-label">Version:</span>
                        <span class="dev-info-value">1.0.0</span>
                    </div>
                    <div class="dev-info-row">
                        <span class="dev-info-label">Last Updated:</span>
                        <span class="dev-info-value">February 2026</span>
                    </div>
                    <p style="margin-top: 14px;">
                        This BMI and health risk assessment application was developed to provide
                        users with evidence-based information about body mass index, hypertension risks,
                        and WHO guidelines. The application combines statistical analysis and epidemiological
                        data with interactive visualizations to help users understand and monitor their health metrics.
                    </p>

                    <h4>Technology Stack</h4>
                    <div class="dev-tech-stack">
                        <span class="dev-tech-badge">R</span>
                        <span class="dev-tech-badge">Shiny</span>
                        <span class="dev-tech-badge">bslib</span>
                        <span class="dev-tech-badge">ggplot2</span>
                        <span class="dev-tech-badge">dplyr</span>
                        <span class="dev-tech-badge">HTML/CSS</span>
                        <span class="dev-tech-badge">JavaScript</span>
                    </div>
                </div>

                <div class="dev-section">
                    <h3>Data Sources & Acknowledgments</h3>
                    <p>
                        All health guidelines and BMI classifications are sourced from the
                        <strong>World Health Organization (WHO)</strong> and peer-reviewed epidemiological
                        studies. Hypertension risk data is based on population-based cohort studies and
                        meta-analyses published in leading medical and public health journals.
                    </p>
                    <p style="margin-top: 10px;">
                        Special thanks to the open-source R community and the developers of Shiny,
                        bslib, and related packages that made this application possible.
                    </p>
                </div>

                <div class="dev-section">
                    <h3>Disclaimer</h3>
                    <p>
                        This application is designed for educational and informational purposes only.
                        It is not intended to replace professional medical advice, diagnosis, or treatment.
                        Always consult with qualified healthcare providers regarding any health concerns
                        or before making any decisions related to your health.
                    </p>
                </div>
            </div>
            ')
            ),

            full_screen = TRUE
        )
    )


)



server <- function(input, output, session) {

    # Validate weight input with popup
    observeEvent(input$weight, {
        if(!is.na(input$weight) && input$weight < 0) {
            showModal(modalDialog(
                title = "Invalid Weight",
                "Weight cannot be negative. Setting to 0.",
                easyClose = TRUE,
                footer = modalButton("OK")
            ))
            updateNumericInput(session, "weight", value = 0)
        }
        if(!is.na(input$weight) && input$weight > 500) {
            showModal(modalDialog(
                title = "Invalid Weight",
                "Weight cannot exceed 500. Setting to 500.",
                easyClose = TRUE,
                footer = modalButton("OK")
            ))
            updateNumericInput(session, "weight", value = 500)
        }
    })

    # Validate height input with popup
    observeEvent(input$height, {
        if(!is.na(input$height) && input$height < 0) {
            showModal(modalDialog(
                title = "Invalid Height",
                "Height cannot be negative. Setting to 0.",
                easyClose = TRUE,
                footer = modalButton("OK")
            ))
            updateNumericInput(session, "height", value = 0)
        }

        # Adjust max based on unit
        max_height <- if(input$height_unit == "Centimetres") 300 else 3

        if(!is.na(input$height) && input$height > max_height) {
            showModal(modalDialog(
                title = "Invalid Height",
                paste0("Height cannot exceed ", max_height,
                       if(input$height_unit == "Centimetres") " cm" else " meters",
                       ". Setting to ", max_height, "."),
                easyClose = TRUE,
                footer = modalButton("OK")
            ))
            updateNumericInput(session, "height", value = max_height)
        }
    })

    # Validate on calculation button click
    observeEvent(input$run, {
        if(is.na(input$weight) || input$weight <= 0) {
            showModal(modalDialog(
                title = "Error",
                "Please enter a valid weight greater than zero.",
                easyClose = TRUE,
                footer = modalButton("OK")
            ))
            return()
        }
        if(is.na(input$height) || input$height <= 0) {
            showModal(modalDialog(
                title = "Error",
                "Please enter a valid height greater than zero.",
                easyClose = TRUE,
                footer = modalButton("OK")
            ))
            return()
        }
    })

    numerator <- eventReactive(input$run, {
        req(input$weight > 0)

        if(input$weight_unit == "Grams"){
            input$weight / 1000
        } else {
            input$weight
        }
    })

    denominator <- eventReactive(input$run, {
        req(input$height > 0)

        if(input$height_unit == "Centimetre"){
            input$height / 100
        } else {
            input$height
        }
    })

    output$bmi <- renderText({
        round(numerator() / denominator()^2, 1)
    })

    output$bmi_status <- renderText({
        bmi_value <- numerator() / denominator()^2
        if(bmi_value < 18.5) {
            "Underweight"
        } else if(bmi_value < 25) {
            "Normal weight"
        } else if(bmi_value < 30) {
            "Overweight"
        } else if(bmi_value < 35) {
            "Obesity Class I"
        } else if(bmi_value < 40) {
            "Obesity Class II"
        } else {
            "Obesity Class III"
        }
    })

    output$health_risk <- renderText({
        bmi_value <- numerator() / denominator()^2
        if(bmi_value < 18.5) {
            "Malnutrition risk"
        } else if(bmi_value < 25) {
            "Optimal"
        } else if(bmi_value < 30) {
            "Moderate risk"
        } else if(bmi_value < 35) {
            "High risk"
        } else if(bmi_value < 40) {
            "Severe risk"
        } else {
            "Very high risk"
        }
    })


    output$bmi_box <- renderUI({
        value_box(
            max_height = 120,
            title = "Body Mass Index",
            value = textOutput("bmi"),
            showcase = bs_icon("person-lines-fill"),
            theme = "primary"
        )
    })

    output$status_box <- renderUI({
        bmi_value <- numerator() / denominator()^2

        # Determine theme color based on BMI
        box_theme <- if(bmi_value < 18.5) {
            "warning"  # Orange for underweight
        } else if(bmi_value < 25) {
            "success"  # Green for normal
        } else if(bmi_value < 30) {
            "warning"  # Orange for overweight
        } else if(bmi_value < 35) {
            "danger"   # Red for obesity class I
        } else {
            "danger"   # Red for obesity class II & III
        }

        value_box(
            max_height = 120,
            title = "Status",
            value = textOutput("bmi_status"),
            showcase = bs_icon("speedometer2"),
            theme = box_theme
        )
    })

    output$risk_box <- renderUI({
        bmi_value <- numerator() / denominator()^2

        # Determine theme color based on risk
        box_theme <- if(bmi_value < 18.5) {
            "warning"  # Orange - malnutrition risk
        } else if(bmi_value < 25) {
            "success"  # Green - optimal
        } else if(bmi_value < 30) {
            "warning"  # Orange - moderate risk
        } else if(bmi_value < 35) {
            "danger"   # Red - high risk
        } else {
            "danger"   # Red - severe/very high risk
        }

        value_box(
            max_height = 120,
            title = "Overall Risk",
            value = textOutput("health_risk"),
            showcase = bs_icon("exclamation-diamond"),
            theme = box_theme
        )
    })
}
shinyApp(ui = ui, server = server)
