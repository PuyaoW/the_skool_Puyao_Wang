# the_skool_Puyao_Wang
Analysis of YH Applications and Admission Results

# Analysis of Higher Vocational Education (YH) Applications 2025 – The Skool

In this project, I analyze the outcomes of the 2025 application round for
Higher Vocational Education (YH) programs. The objective is to provide
The Skool with a basis for comparing fields of study and exploring
potential specializations within the Data/IT sector for future
applications.

## Data and Methodology

I import tables 3 and 4 from an Excel file using DuckDB and perform the
analysis via SQL within a Python notebook.

- **Basic Analysis:** I compare metrics such as the total number of
applications, the number of approved applications, and the distribution
across different study formats.
- **In-depth Analysis:** I utilize window functions, set operations, and
regular expressions to investigate specific specializations and
keywords within the Data/IT domain.
- **Bonus Task:** I link tables 3 and 4 using the reference number
(*diarienummer*) to display decisions, counties, and municipalities for
applications that span multiple municipalities.

## Example of Results

### Approvals within Data/IT

![Antal beviljade ansökningar per utbildningsnamn inom Data/IT](screenshots/data-it-beviljade.png)

The table displays the number of applications approved for each
program name. It shows the absolute number of approvals, not the
approval rate. ### Applications with AI or ML keywords

![Results for applications matching AI or ML keywords](screenshots/ai-ml-resultat.png)

Out of 31 applications within the Data/IT field where the name of the educational program or the SUN5 specialization matched "AI," "ML," "Machine Learning," or "Deep Learning," 1 (3.23%) was approved. This result pertains specifically to the selected keywords within this application round and does not represent all AI-related educational programs.

### Verification after merging

![Verification of row count and unique reference numbers after merging](screenshots/kontroll-sammanslagning.png)

Following the merge, the number of rows increased from 1,184 to 1,725, yet the number of unique applications remained 1,184. No reference numbers were lost or added. An application may appear across multiple rows if it encompasses several municipalities.

## Running the analysis

1. Install the project dependencies using `uv sync`.
2. Place the Excel file in the `data/` folder, using the filename specified in `sql/ingest_result.sql`.
3. Open `ansokningsomgang_result.ipynb`, select the project's `.venv` as the Python kernel, and execute the cells from top to bottom.