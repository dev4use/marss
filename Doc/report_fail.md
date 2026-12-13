# Test Report (FAILED/SKIPPED)

**Generated**: 2026-12-13 16:03:07

## Summary
- **Total Tests**: 1
- **Passed**: 0
- **Failed**: 1
- **Skipped**: 0
- **Total Duration**: 3.26s

## Test Results

---

### Feature: Générer le site statique
- **File**: `generation.feature`




#### [FAIL] Scenario: récupérer la configuration interne
- **Status**: FAILED
- **Duration**: 0.04s


**Steps:**

1. [PASS] **Given** Je Ne Précise Pas La Configuration (0.00s)

2. [PASS] **When** je récupère la configuration (0.01s)

3. [FAIL] **Then** Je Recois La Configuration par défaut (0.01s) — `generation.feature:14`
- **Failure Location**: `/home/user/Documents/marss/Tests/Steps/generation.py:119`

- **Error**:
```
fixturefunc = <function lire_configuration_defaut at 0x7e1d5ba02b60>, request = <FixtureRequest for <Function test_conf_parDefaut>>
kwargs = {'echanges': {'confData': {'familles': {'BUG': {'description': 'Traitement des incidents en cours de projet', 'titre':.../Theme/index.txt', 'host': '0.0.0.0', ...}, 'confFile': '/home/user/Documents/marss/Tests/Steps/../../Conf/conf.yaml'}}

    def call_fixture_func(
        fixturefunc: _FixtureFunc[FixtureValue], request: FixtureRequest, kwargs
    ) -> FixtureValue:
        if inspect.isgeneratorfunction(fixturefunc):
            fixturefunc = cast(Callable[..., Generator[FixtureValue]], fixturefunc)
            generator = fixturefunc(**kwargs)
            try:
                fixture_result = next(generator)
            except StopIteration:
                raise ValueError(f"{request.fixturename} did not yield a value") from None
            finalizer = functools.partial(_teardown_yield_fixture, fixturefunc, generator)
            request.addfinalizer(finalizer)
        else:
            fixturefunc = cast(Callable[..., FixtureValue], fixturefunc)
>           fixture_result = fixturefunc(**kwargs)
                             ^^^^^^^^^^^^^^^^^^^^^

.venv/lib/python3.12/site-packages/_pytest/fixtures.py:915: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

echanges = {'confData': {'familles': {'BUG': {'description': 'Traitement des incidents en cours de projet', 'titre': 'incidents l...s/Theme/index.txt', 'host': '0.0.0.0', ...}, 'confFile': '/home/user/Documents/marss/Tests/Steps/../../Conf/conf.yaml'}

    @then("Je Recois La Configuration par défaut")
    def lire_configuration_defaut(echanges):
    
>       assert echanges['confData']['version'] == data.version_actuelle
E       AssertionError: assert 'ST-2.0.1' == 'ST-2.0.0'
E         
E         [0m[91m- ST-2.0.0[39;49;00m[90m[39;49;00m
E         ?        ^[90m[39;49;00m
E         [92m+ ST-2.0.1[39;49;00m[90m[39;49;00m
E         ?        ^[90m[39;49;00m

Tests/Steps/generation.py:119: AssertionError
```

