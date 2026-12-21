# Test Report (FAILED/SKIPPED)

**Generated**: 2026-12-21 14:41:15

## Summary
- **Total Tests**: 1
- **Passed**: 0
- **Failed**: 1
- **Skipped**: 0
- **Total Duration**: 3.41s

## Test Results

---

### Feature: Générer le site statique
- **File**: `generation.feature`




#### [FAIL] Scenario: liste des posts sans les pages de footer
- **Status**: FAILED
- **Duration**: 0.01s


**Steps:**

1. [PASS] **Given** la liste des posts comprend des pages footer (0.00s)

2. [PASS] **When** je prévois de ne récupérer que les nouveautés (0.00s)

3. [FAIL] **Then** j'attends avant traitement une liste expurgée (0.00s) — `generation.feature:171`
- **Failure Location**: `/home/user/Documents/marss/Tests/Steps/generation.py:85`

- **Error**:
```
fixturefunc = <function liste_expurgee at 0x76eb7bbaa660>, request = <FixtureRequest for <Function test_liste_path_expurgee>>
kwargs = {'echanges': {'liste_finale': array([PosixPath('/home/user/Documents/marss/Content/BUG-040-nom-categorie-dans-lien-pos.../PROJET-versions-editeur.md'), PosixPath('/home/user/Documents/marss/Content/TEST-BDD-a-bien-definir-decidement.md')]}}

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
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

echanges = {'liste_finale': array([PosixPath('/home/user/Documents/marss/Content/BUG-040-nom-categorie-dans-lien-post.md'),
     ...t/PROJET-versions-editeur.md'), PosixPath('/home/user/Documents/marss/Content/TEST-BDD-a-bien-definir-decidement.md')]}

    @then("j'attends avant traitement une liste expurgée")
    def liste_expurgee(echanges):
        assert  len(echanges["liste_finale"]) == 3
>       assert  len(echanges["liste_finale"]) == 5
E       AssertionError: assert 3 == 5
E        +  where 3 = len(array([PosixPath('/home/user/Documents/marss/Content/BUG-040-nom-categorie-dans-lien-post.md'),\n       PosixPath('/home/user/Documents/marss/Content/BUG-042-titre-navigateur-page-accueil.md'),\n       PosixPath('/home/user/Documents/marss/Content/PROJET-versions-editeur.md')],\n      dtype=object))

Tests/Steps/generation.py:85: AssertionError
```

