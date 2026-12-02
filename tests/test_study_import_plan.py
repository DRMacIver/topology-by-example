"""Import plans preserve context bytes and never attest verification."""

from copy import deepcopy
from dataclasses import FrozenInstanceError
import hashlib
import json
from pathlib import Path
import sys

import pytest

sys.path.insert(0, str(Path(__file__).parents[1] / "tools"))
from study_import_plan import (
    IMPORT_KINDS,
    ImportSpec,
    SourceParts,
    body_digest,
    imports_from_plan,
    make_import_plan,
    normalize_imports,
    require_modules,
    select_import_plan,
    validate_import_plan,
)


def plan(body="theorem t : True := True.intro\n", imports=None, prefix="Synthetic.Bundle"):
    if imports is None:
        imports = [ImportSpec("import", "Synthetic.Old")]
    return make_import_plan(body, imports, module_prefix=prefix)


def test_all_import_kinds_and_order_survive_json_roundtrip():
    imports = [ImportSpec(kind, "Synthetic.Provider") for kind in sorted(IMPORT_KINDS, reverse=True)]
    imports += [imports[0]]  # Do not silently deduplicate an explicit elaboration context.
    saved = json.loads(json.dumps(plan(imports=imports)))
    assert imports_from_plan(saved) == tuple(imports)
    assert validate_import_plan(saved) == saved


def test_structural_render_does_not_strip_import_like_body_lines():
    body = '/-\nimport Not.An.Import\n-/\ndef text := "public meta import Not.An.Import"\n'
    parts = SourceParts("/- copyright -/\nmodule\n", [ImportSpec("public import", "Mathlib")], body)
    assert parts.non_import_source == parts.preamble + body
    assert parts.render() == parts.preamble + "public import Mathlib\n" + body
    changed = parts.render([ImportSpec("public meta import all", "Other.Provider")])
    assert changed == parts.preamble + "public meta import all Other.Provider\n" + body


def test_source_parts_copy_the_import_sequence():
    original = [{"kind": "import", "module": "Mathlib"}]
    parts = SourceParts("", original, "-- body\n")
    original[0]["module"] = "Other.Provider"
    assert parts.imports == (ImportSpec("import", "Mathlib"),)
    with pytest.raises(FrozenInstanceError):
        parts.body = "changed"


def test_digest_is_exact_utf8_including_nonimport_header():
    parts = SourceParts("module\n", [], "-- ∀\n")
    assert body_digest(parts.non_import_source) == hashlib.sha256(b"module\n-- \xe2\x88\x80\n").hexdigest()
    assert body_digest("-- ∀\n") != body_digest("-- ∀\r\n")
    assert body_digest("x") != body_digest("x\n")
    assert body_digest(parts.non_import_source) != body_digest(parts.body)


def test_identical_body_retains_old_imports_despite_new_catalogue():
    old = plan(imports=[ImportSpec("public meta import", "Synthetic.Old")])
    current = [ImportSpec("import", "Synthetic.Old"), ImportSpec("import", "Synthetic.New")]
    chosen = select_import_plan("theorem t : True := True.intro\n", current,
                                module_prefix="Synthetic.Bundle", previous_plan=old)
    assert chosen == old
    chosen["imports"][0]["module"] = "Synthetic.Mutated"
    assert old["imports"][0]["module"] == "Synthetic.Old"


@pytest.mark.parametrize("body,prefix", [
    ("theorem t : False := by contradiction\n", "Synthetic.Bundle"),
    ("theorem t : True := True.intro\n", "Synthetic.OtherBundle"),
])
def test_changed_body_or_prefix_selects_current_defaults(body, prefix):
    current = [ImportSpec("public import", "Synthetic.New")]
    chosen = select_import_plan(body, current, module_prefix=prefix, previous_plan=plan())
    assert chosen == make_import_plan(body, current, module_prefix=prefix)


def test_first_run_selects_current_imports_and_has_no_proof_claim():
    chosen = select_import_plan("body", [], module_prefix="Synthetic.Bundle")
    assert set(chosen) == {"format", "module_prefix", "body_sha256", "imports"}
    assert chosen == make_import_plan("body", [], module_prefix="Synthetic.Bundle")


@pytest.mark.parametrize("change", [
    lambda p: p.update(status="verified"),
    lambda p: p.pop("body_sha256"),
    lambda p: p.update(format=True),
    lambda p: p.update(format=2),
    lambda p: p.update(module_prefix="Synthetic.Bundle\nimport Evil"),
    lambda p: p.update(body_sha256="0" * 63),
    lambda p: p.update(body_sha256="F" * 64),
    lambda p: p.update(imports=()),
    lambda p: p.update(imports=[ImportSpec("import", "Mathlib")]),
    lambda p: p["imports"][0].update(extra="ignored"),
    lambda p: p["imports"][0].update(kind="private import"),
    lambda p: p["imports"][0].update(module="Mathlib\nset_option trustLevel 1"),
])
def test_malformed_plans_fail_even_when_body_would_change(change):
    previous = deepcopy(plan())
    change(previous)
    with pytest.raises(ValueError):
        validate_import_plan(previous)
    with pytest.raises(ValueError):
        select_import_plan("new body", [], module_prefix="Synthetic.Bundle", previous_plan=previous)


@pytest.mark.parametrize("imports", ["Mathlib", {ImportSpec("import", "Mathlib")},
                                      {"kind": "import", "module": "Mathlib"}, None])
def test_only_explicit_ordered_import_sequences_are_accepted(imports):
    with pytest.raises(ValueError, match="ordered sequence"):
        normalize_imports(imports)


def test_required_modules_cannot_be_dropped_but_flags_and_order_are_preserved():
    imports = [ImportSpec("public import", "Framework"), ImportSpec("meta import", "Provider")]
    assert require_modules(imports, ["Framework"]) == tuple(imports)
    with pytest.raises(ValueError, match="missing required imports: Mathlib"):
        require_modules(imports, ["Framework", "Mathlib"])
