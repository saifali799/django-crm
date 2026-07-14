import sys
import urllib.request
import urllib.error
import time

def verify_app_health(target_url, max_retries=5, delay_seconds=5):
    """
    Pings the deployed Django server to verify it is active.
    Retries multiple times to allow the server time to start up.
    """
    print(f" Starting health check for: {target_url}")
    print(f" Allowing up to {max_retries * delay_seconds} seconds for startup...")

    for attempt in range(1, max_retries + 1):
        try:
            # We add a short timeout so the request doesn't hang forever
            response = urllib.request.urlopen(target_url, timeout=5)
            status = response.getcode()
            
            if status == 200:
                print(f"\n Success! Server responded with HTTP {status} on attempt {attempt}.")
                return True
                
        except urllib.error.HTTPError as e:
            # Server responded but with an error status (e.g. 500)
            print(f" Attempt {attempt}: Received error response code {e.code}")
        except urllib.error.URLError as e:
            # Server is completely unreachable or starting up
            print(f" Attempt {attempt}: Server is unreachable... (Waiting {delay_seconds}s)")
            
        time.sleep(delay_seconds)
        
    print("\n Health check failed! The application did not start successfully.")
    return False

if __name__ == "__main__":
    # In production, we'll pass the AWS public IP. 
    # For local testing, we fall back to localhost.
    url = sys.argv[1] if len(sys.argv) > 1 else "http://localhost:8000"
    
    success = verify_app_health(url)
    
    if not success:
        sys.exit(1)