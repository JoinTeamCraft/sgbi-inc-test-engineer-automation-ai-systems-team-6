import os

class EnvConfig:
    """
    Environment configuration provider for Robot Framework.
    Values can be set via environment variables or fall back to defaults.
    """

    ROBOT_LIBRARY_SCOPE = 'GLOBAL'

    def __init__(self):
        # Default values (can be overridden by environment variables)
        self.defaults = {
            "URL": "https://morent-car.archisacademy.com/",
            "BROWSER": "Chrome",
            "HEADLESS": "false",  # default visible browser
            "EMAIL": "your_registered_email@example.com",
            "PASSWORD": "your_valid_password"
        }

    def get_config_value(self, key: str) -> str:
        """
        Robot keyword: Get Config Value
        Usage in Robot: ${url}=    Get Config Value    URL
        """
        return os.getenv(key, self.defaults.get(key))
