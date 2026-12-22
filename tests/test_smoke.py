from melon_nn import main


def test_main_runs(capsys):
    main()
    assert "melon-nn" in capsys.readouterr().out
