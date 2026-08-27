def test_import():
    import main
    assert callable(main.main)
