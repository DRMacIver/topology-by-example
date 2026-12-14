"""Generated public definitions carry real documentation in their defining module."""

import importlib.util
from pathlib import Path
import re
import shutil

import pytest

from topology_by_example.content import load_content


spec = importlib.util.spec_from_file_location('generated_documentation_bundle',
                                             Path(__file__).parents[1] / 'tools/study_certificate_bundle.py')
bundle = importlib.util.module_from_spec(spec)
spec.loader.exec_module(bundle)


def public_definition_docs(source):
    """Inspect the controlled generated grammar, including noncomputable defs.

    Private rule abbreviations and theorems are outside docBlame's scope.
    This does not attempt to replace Lean's documentation or syntax checking.
    """
    declarations = re.compile(
        r'^[ \t]*(?P<modifiers>(?:(?:public|private|protected|noncomputable|unsafe)\s+)*)'
        r'(?:def|abbrev|opaque|inductive|structure|class)\s+(?P<name>\S+)', re.M)
    result = {}
    for match in declarations.finditer(source):
        if 'private' in match['modifiers'].split():
            continue
        doc = re.search(r'/--((?:(?!-/).)*)-/\s*$', source[:match.start()], re.S)
        assert doc is not None, f"undocumented public definition: {match['name']}"
        assert doc[1].strip(), match['name']
        result[match['name']] = doc[1].strip()
    assert 'nolint docBlame' not in source
    assert 'set_option linter.docBlame false' not in source
    return result


@pytest.fixture
def toy_content(tmp_path):
    root = tmp_path / 'content'
    shutil.copytree(Path(__file__).parent / 'fixtures/content', root)
    for path in root.rglob('*.md'):
        text = path.read_text().replace('lean: null', 'lean: {type: Toy, module: Toy}')
        text = re.sub(r'^status: (proved|claimed)$', 'status: lean\nlean: Toy.decl', text, flags=re.M)
        path.write_text(text)
    return load_content(root)


def test_all_bundle_public_definitions_have_local_docstrings(toy_content):
    inventory = {'properties': ['alpha', 'beta', 'gamma'],
                 'rows': [{'pattern': '110', 'verified_witnesses': ['s110']},
                          {'pattern': '001', 'verified_witnesses': ['s001']}]}
    sources, _ = bundle.generate(toy_content, inventory['properties'], inventory)
    docs = {name: public_definition_docs(source) for name, source in sources.items()}
    candidates = docs['CandidateCoverage.lean']
    assert {'rowValue', 'candidates', 'projection', 'clauses', 'proposition', 'topologyRow'} <= set(candidates)
    assert any(name.startswith('cert') for name in candidates)
    assert set(docs['AllWitnessRows.lean']) == {
        'studyProperty', 'studyRow', 'realisedRows', 'witnessWord', 'witnessRows',
    }
    assert set(docs['StudyClassification.lean']) == {'classify'}
    assert 'bit zero' in candidates['rowValue']
    assert 'carriers in `Type`' in docs['AllWitnessRows.lean']['realisedRows']
    assert 'exhaustive candidate cover' in docs['StudyClassification.lean']['classify']
    candidate_source = sources['CandidateCoverage.lean']
    rules = re.findall(r'^theorem rule\d+\b', candidate_source, re.M)
    assert rules
    assert len(re.findall(r'^@\[nolint unusedArguments\]\ntheorem rule\d+\b',
                          candidate_source, re.M)) == len(rules)
    assert 'uniform rule signature, including topology instances for cardinality rules' in candidate_source
    assert 'set_option linter.unusedArguments false' not in candidate_source


def test_recursive_certificate_chunks_are_documented():
    from study_certificate import build_certificate, render

    data = build_certificate([f'p{i}' for i in range(10)], list(range(10)), [[1, -1]], ['tautology'])
    source = render(data)
    docs = public_definition_docs(source)
    certificates = {n.removeprefix('cert') for n in docs if n.startswith('cert')}
    assert len(certificates) > 1  # exercise emit's recursive branch too
    for index in certificates:
        assert f'node {index}' in docs[f'cert{index}']
        assert f'`checked{index}`' in docs[f'cert{index}']
        assert f'theorem checked{index} : Certificate.checkMask ' in source


@pytest.mark.parametrize('witnesses', [[], [{'pattern': '1'}]])
def test_counting_definitions_document_empty_and_singleton_tables(witnesses):
    from study_witness_certificate import counting_declarations

    docs = public_definition_docs('\n'.join(counting_declarations(witnesses, 1)))
    assert set(docs) == ({'realisedRows', 'witnessWord', 'witnessRows'} if witnesses else {'realisedRows'})


def test_generated_resource_scopes_preserve_command_bodies_and_prefixes():
    from study_generated_lean import HEARTBEATS, scoped_heartbeats

    source = '''namespace Toy
/-- A documented declaration. -/
@[nolint unusedArguments]
theorem outer : True := by
  have inner : True := by trivial
  -- theorem nested : True := True.intro
  exact inner
assert_standard_axioms outer
noncomputable def value : Nat := 1
end Toy
'''
    scoped = scoped_heartbeats(source)
    assert scoped.count(HEARTBEATS) == 3
    assert scoped.replace(HEARTBEATS, '') == source
    assert HEARTBEATS + '/-- A documented declaration. -/\n@[nolint unusedArguments]\ntheorem' in scoped
    assert HEARTBEATS + 'assert_standard_axioms outer' in scoped
    with pytest.raises(ValueError, match='unexpected generated command'):
        scoped_heartbeats('/-- Misplaced documentation. -/\nnamespace Toy\n')
    with pytest.raises(ValueError, match='unfinished generated declaration'):
        scoped_heartbeats('/-- Unfinished documentation.\n')


# Per-command style linters that purely generated Lean may switch off (`GENERATED_STYLE_LINTERS`;
# the owner approved switching off the whitespace linter in generated files on 2026-12-05).
STYLE_LINTERS = {
    'dupNamespace', 'unnecessarySeqFocus', 'style.docString', 'style.nameCheck',
    'internalConstructors', 'tacticAnalysis', 'overlappingInstances', 'concreteInstances',
    'unusedDecidableInType', 'unusedFintypeInType', 'style.whitespace',
}
# Generated-only exceptions: unwrapped lines and long tables, the tactic-shape linters of the
# shards, and the interface module's documented private-module exception.
APPROVED_LINTERS = STYLE_LINTERS | {
    'style.longLine', 'longDeclaration', 'unusedTactic', 'unreachableTactic', 'privateModule'}
_DISABLED = re.compile(r'^set_option (?:weak\.)?linter\.(\S+) false(?: in)?$', re.M)


def approved_linters(name):
    """Linters a generated file may switch off. Only `ContentCheck` (and its shards: family
    conditions bound by name), `SliceCheck.lean` (inline conditional proofs below the shard
    threshold), and the conditional shards (uniform axiom contexts) also switch off
    `unusedVariables`."""
    if (name in {'ContentCheck.lean', 'SliceCheck.lean'} or name.startswith('ContentCheck/')
            or name.startswith('SliceCheckConditional')):
        return APPROVED_LINTERS | {'unusedVariables'}
    return APPROVED_LINTERS


def check_disabled_linters(name, source):
    disabled = set(_DISABLED.findall(source))
    assert disabled <= approved_linters(name), (name, disabled - approved_linters(name))
    assert 'mathlibStandardSet' not in source, name


def test_generated_style_linters_are_only_style_linters():
    from topology_by_example.content_lean import GENERATED_STYLE_LINTERS

    assert set(GENERATED_STYLE_LINTERS) <= STYLE_LINTERS


def test_committed_generated_lean_switches_off_only_approved_linters():
    lean = Path(__file__).parents[1] / 'lean/TopologyByExample'
    files = [*lean.glob('Generated/*.lean'),
             *lean.glob('Generated/ContentCheck/*.lean'),
             *lean.glob('Slices/ConnectednessSeparationCovering/*.lean')]
    assert files
    for path in files:
        key = path.relative_to(lean / 'Generated').as_posix() if path.is_relative_to(lean / 'Generated') else path.name
        check_disabled_linters(key, path.read_text(encoding='utf-8'))


def test_all_generated_resource_limits_are_scoped_and_explained(toy_content):
    from study_generated_lean import GENERATED_STYLE, HEARTBEATS
    from study_interface_check import render as render_interface

    inventory = {'properties': ['alpha', 'beta', 'gamma'],
                 'rows': [{'pattern': '110', 'verified_witnesses': ['s110']}]}
    sources, manifest = bundle.generate(toy_content, inventory['properties'], inventory)
    sources['CurrentInterface.lean'] = render_interface(toy_content, manifest)
    for name, source in sources.items():
        assert GENERATED_STYLE in source, name
        assert not re.search(r'^set_option maxHeartbeats 0$', source, re.M), name
        assert source.count('set_option maxHeartbeats 0 in\n') == source.count(HEARTBEATS), name
        assert not re.search(r'^ +(?:open|namespace|set_option|def|theorem|/--)\b', source, re.M), name
        check_disabled_linters(name, source)
        public_definition_docs(source)


def test_verifier_options_match_the_pinned_package_options():
    import tomllib

    config = tomllib.loads((Path(__file__).parents[1] / 'lean/lakefile.toml').read_text())
    def options(table, prefix=''):
        for key, value in table.items():
            name = prefix + key
            if isinstance(value, dict):
                yield from options(value, name + '.')
            else:
                yield f'-D{name}={str(value).lower() if isinstance(value, bool) else value}'
    expected = {*options(config['leanOptions']), *config.get('moreLeanArgs', [])}
    assert set(bundle.COMPILER_OPTIONS) == {'--error=warning', *expected}
    assert len(bundle.COMPILER_OPTIONS) == len(expected) + 1
