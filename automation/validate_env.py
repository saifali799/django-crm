import os
import sys
import subprocess

def check_files():
    """Verify essential project files exist."""
    required_files = ["manage.py", "requirements.txt", "crm/settings.py"]
    missing_files = []
    
    print(" Step 1: Verifying physical files...")
    for file_path in required_files:
        if os.path.exists(file_path):
            print(f"   Found: {file_path}")
        else:
            print(f"   Missing: {file_path}")
            missing_files.append(file_path)
            
    if missing_files:
        print("\n Validation Failed: Critical project files are missing.")
        sys.exit(1)

def run_django_check():
    """Run Django's built-in configuration and system integrity check."""
    print("\n Step 2: Running Django system configuration checks...")
    try:
        # Runs the equivalent of 'python manage.py check'
        result = subprocess.run(
            [sys.executable, "manage.py", "check"],
            capture_output=True,
            text=True,
            check=True
        )
        print("  ✔ Django system check passed successfully!")
        print(result.stdout)
    except subprocess.CalledProcessError as e:
        print("\n Django configuration validation failed!")
        print(e.stderr if e.stderr else e.stdout)
        sys.exit(1)

if __name__ == "__main__":
    print("==========================================")
    print(" Starting Pipeline Environment Validation")
    print("==========================================\n")
    
    check_files()
    run_django_check()
    
    print("\n==========================================")
    print(" All Environment Validations Passed!")
    print("==========================================")