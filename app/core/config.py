from pydantic_settings import BaseSettings, SettingsConfigDict

class Setting(BaseSettings):
    ENVIRONMENT: str
    DB_HOST: str
    DB_USER: str
    DB_PASSWORD: str
    DB_PORT: str
    DB_NAME: str

    model_config = SettingsConfigDict(env_file=".env")

setting = Setting()
