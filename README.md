# Clinical Trial Data Management System

A relational database project developed using **Microsoft SQL Server and T-SQL** to model data-management workflows for a simulated pharmaceutical clinical trial.

The database manages study sites, patients, clinical visits, patient randomization, treatment assignments, drug kits, withdrawal reasons, gender information, and state information while maintaining relationships between the different entities.

## Technologies

* Microsoft SQL Server
* T-SQL / SQL
* SQL Server Management Studio (SSMS)
* Relational Database Design

## Database Structure

The project uses the following relational tables:

* **TStudies** — Stores clinical study information.
* **TSites** — Stores participating clinical study sites.
* **TPatients** — Stores patient information and links patients to study sites and randomization codes.
* **TVisitTypes** — Defines visit types such as Screening, Randomization, and Withdrawal.
* **TVisits** — Records patient visits and withdrawal information.
* **TRandomCodes** — Stores study randomization codes, treatment assignments, and availability.
* **TDrugKits** — Tracks drug-kit numbers, treatment type, study site, and visit assignment.
* **TWithdrawReasons** — Stores patient withdrawal reasons.
* **TGenders** — Stores gender reference data.
* **TStates** — Stores state reference data.

## Key Database Relationships

The database uses primary and foreign key relationships to connect clinical-trial information across multiple tables.

Examples include:

* Patients are associated with clinical study sites.
* Patient visits are connected to individual patients.
* Patients can be assigned randomization codes.
* Randomization codes identify treatment assignments.
* Drug kits are associated with study sites and can be assigned to patient visits.
* Study sites are associated with clinical studies.
* Patient demographic information references gender and state data.

## SQL Querying and Data Validation

The project includes multi-table SQL queries that combine patient, visit, randomization, drug-kit, and study-site information.

One of the primary validation queries retrieves:

* Patient ID
* Randomization Code ID
* Visit ID
* Randomization Code
* Randomization Treatment
* Drug Kit Number
* Drug Kit Treatment
* Drug Kit Site
* Patient Site
* Site Number
* Patient Number

The query validates relationships between:

`TPatients` → `TVisits` → `TDrugKits`

and

`TPatients` → `TRandomCodes`

while connecting patient records to:

`TSites`

This allows related clinical-trial information to be retrieved from several normalized tables in a single result set.

## Data Integrity

The database design uses relational keys and nullable fields to support clinical-trial workflows.

For example:

* A patient's `intRandomCodeID` can remain NULL until a randomization code is assigned.
* A drug kit's `intVisitID` can remain NULL while the kit is available.
* Once a drug kit is associated with a visit, the relationship identifies the visit to which that kit has been assigned.
* Withdrawal information can remain NULL for visits where a withdrawal reason does not apply.

These relationships allow the database to represent different stages of a simulated clinical-trial workflow while preserving relational integrity.

## Project Files

### `Final_Project2.sql`

Contains the primary SQL implementation for the clinical-trial database project.

### `CalToStoreProcedure.sql`

Contains additional SQL work associated with the project.

## Running the Project

1. Install Microsoft SQL Server.
2. Open SQL Server Management Studio (SSMS).
3. Clone or download this repository.
4. Open the SQL scripts in SSMS.
5. Execute the scripts in the required order.
6. Run the included queries to review and validate the database results.

> **Note:** This is an academic database project created with simulated data for educational and portfolio purposes. It does not contain real patient or protected health information.

## Skills Demonstrated

* Relational database design
* Microsoft SQL Server
* T-SQL / SQL
* Multi-table queries
* Primary and foreign key relationships
* Data integrity
* Database querying
* Clinical-trial data modeling
* SQL Server Management Studio

## Author

**O. Sylvester Tokou**

Computer Software Development
Cincinnati State Technical and Community College

[GitHub Profile](https://github.com/odjoutchone) | [LinkedIn](https://www.linkedin.com/in/odjoutchone)
