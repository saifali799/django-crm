import os
import sys
from datetime import datetime

def generate_report(ec2_ip):
    # Grab details provided by GitHub Actions default environment variables.
    # If run locally, it falls back to "Local Development".
    commit_sha = os.getenv("GITHUB_SHA", "Local_Test_Commit")[:7]
    actor = os.getenv("GITHUB_ACTOR", "Local_User")
    repo = os.getenv("GITHUB_REPOSITORY", "django-crm")
    run_id = os.getenv("GITHUB_RUN_ID", "Offline")
    
    current_time = datetime.now().strftime("%Y-%m-%d %H:%M:%S UTC")
    app_url = f"http://{ec2_ip}:8000" if ec2_ip != "N/A" else "http://localhost:8000"

    report_markdown = f"""
==================================================
 DEPLOYMENT REPORT: {repo}
==================================================

 STATUS: SUCCESS
 TIME:   {current_time}
 ACTOR:  {actor}
 COMMIT: {commit_sha}

--------------------------------------------------
 APPLICATION ENTRYPOINT
--------------------------------------------------
 Live URL: {app_url}

--------------------------------------------------
 PIPELINE RUN DETAILS
--------------------------------------------------
 GitHub Actions Run ID: {run_id}
 Environment:           Production (AWS EC2)

==================================================
"""
    return report_markdown

if __name__ == "__main__":
    # If the pipeline passes us an EC2 IP address, we use it. Otherwise, defaults to N/A.
    ec2_address = sys.argv[1] if len(sys.argv) > 1 else "N/A"
    
    report = generate_report(ec2_address)
    print(report)
    
    # Optional: Save the report as a physical file so GitHub Actions can archive it
    try:
        with open("deployment_report.txt", "w") as f:
            f.write(report)
    except IOError as e:
        print(f" Could not save report file: {e}")