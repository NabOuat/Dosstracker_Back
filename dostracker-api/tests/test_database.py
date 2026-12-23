import pytest

from app import database


@pytest.mark.parametrize(
    ("client_factory", "key_name", "key_value"),
    [
        ("get_supabase", "SUPABASE_KEY", "sb_publishable_test_key"),
        ("get_supabase_admin", "SUPABASE_SERVICE_KEY", "sb_secret_test_key"),
    ],
)
def test_new_supabase_api_key_formats_are_accepted(
    monkeypatch, client_factory, key_name, key_value
):
    monkeypatch.setattr(database, "SUPABASE_URL", "https://example.supabase.co")
    monkeypatch.setattr(database, key_name, key_value)
    monkeypatch.setattr(database, "_supabase", None)
    monkeypatch.setattr(database, "_supabase_admin", None)

    client = getattr(database, client_factory)()

    assert client is not None
