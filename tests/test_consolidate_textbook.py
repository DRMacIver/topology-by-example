"""Tests for tools/consolidate_textbook.py on a tiny synthetic library (no Lean needed)."""

from __future__ import annotations

import importlib.util
import json
import re
import sys
from pathlib import Path

import pytest

SCRIPT = Path(__file__).parents[1] / "tools" / "consolidate_textbook.py"
spec = importlib.util.spec_from_file_location("consolidate_textbook", SCRIPT)
ct = importlib.util.module_from_spec(spec)
sys.modules["consolidate_textbook"] = ct
spec.loader.exec_module(ct)

HEADER = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
"""
WHO = ("This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who\n"
       "reviews it and is responsible for it.")


def item(imports: list[str], title: str, body: str) -> str:
    imps = "".join(f"import {i}\n" for i in imports)
    return f"{HEADER}{imps}\n/-!\n# {title}\n\nSome prose.\n\n{WHO}\n-/\n\n{body}\n"


def make_lib(root: Path, extra: dict[str, str] | None = None) -> Path:
    files = {
        "Lib.lean": "import Lib.G.Basic\nimport Lib.A\n",
        "Lib/A.lean": HEADER + "import Lib.A.X\nimport Lib.A.Y\n",
        "Lib/G/Basic.lean": item(["Mathlib"], "Lib G basic", "namespace Lib\n\ndef base : Nat := 1\n\nend Lib"),
        "Lib/A/X.lean": item(
            ["Lib.G.Basic"], "Lib 1.1: X",
            "namespace Lib\n\nopen Set\n\nprivate def helper : Nat := base\n\ntheorem x_thm : helper = 1 := rfl\n\n"
            "end Lib",
        ),
        "Lib/G/Two.lean": item(
            ["Lib.G.Basic", "Lib.A.X"], "Lib G two", "namespace Lib\n\ndef two : Nat := base + 1\n\nend Lib"
        ),
        "Lib/A/Y.lean": item(
            ["Lib.G.Two", "Mathlib"], "Lib 1.2: Y",
            "noncomputable section\n\nnamespace Lib\n\n-- helper in a comment stays\n"
            "private theorem helper : two = 2 := rfl\n\n"
            "theorem y_thm : two = 2 := helper.symm.symm\n\ntheorem y2 : two = 2 := @helper\n\n"
            "theorem y3 : two = 2 := Lib.helper\n\ntheorem y4 := Other.helper\n\nend Lib",
        ),
    }
    files.update(extra or {})
    for rel, txt in files.items():
        p = root / rel
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(txt)
    return root


def make_flat_lib(root: Path) -> Path:
    """The same library without the G <-> A cycle (G.Two no longer imports A.X)."""
    src = make_lib(root)
    (src / "Lib/G/Two.lean").write_text(
        item(["Lib.G.Basic"], "Lib G two", "namespace Lib\n\ndef two : Nat := base + 1\n\nend Lib")
    )
    return src


def run(src: Path, **kw):
    return ct.consolidate(src, "Lib", **kw)


def imports_of(txt: str) -> list[str]:
    return re.findall(r"^import (\S+)$", txt, re.M)


def test_grouping_layers_and_acyclicity(tmp_path):
    res = run(make_lib(tmp_path))
    mods = {nm["name"]: nm for nm in res.map["new_modules"]}
    # G and A import each other (G.Two -> A.X -> G.Basic; A.Y -> G.Two), so both groups are layered
    assert res.map["modules"] == {
        "Lib.A.X": "Lib.A.Part1",
        "Lib.A.Y": "Lib.A.Part2",
        "Lib.G.Basic": "Lib.G.Part1",
        "Lib.G.Two": "Lib.G.Part2",
    }
    assert res.map["umbrellas"]["Lib.A"] == ["Lib.A.Part1", "Lib.A.Part2"]
    graph = {n: [i for i in m["imports"] if i.startswith("Lib")] for n, m in mods.items()}
    ct.check_acyclic([ct.NewModule(n, [], imports=i) for n, i in graph.items()])
    assert graph["Lib.A.Part2"] == ["Lib.G.Part2"]
    assert imports_of(res.files["Lib.lean"]) == ["Lib.G", "Lib.A"]
    assert imports_of(res.files["Lib/A.lean"]) == ["Lib.A.Part1", "Lib.A.Part2"]


def test_directory_groups_merge_without_cycle(tmp_path):
    res = run(make_flat_lib(tmp_path))
    assert res.map["modules"] == {
        "Lib.A.X": "Lib.A", "Lib.A.Y": "Lib.A", "Lib.G.Basic": "Lib.G", "Lib.G.Two": "Lib.G",
    }
    a = res.files["Lib/A.lean"]
    assert imports_of(a) == ["Mathlib", "Lib.G"]  # union, rewritten, deduplicated, no self-import
    assert a.index("section X") < a.index("section Y")
    assert res.map["new_umbrellas"] == {}


def test_max_lines_splits_in_order(tmp_path):
    res = run(make_flat_lib(tmp_path), max_lines=5)
    assert res.map["modules"]["Lib.A.X"] == "Lib.A.Part1"
    assert res.map["modules"]["Lib.A.Y"] == "Lib.A.Part2"
    assert res.map["new_umbrellas"]["Lib.A"] == ["Lib.A.Part1", "Lib.A.Part2"]
    assert imports_of(res.files["Lib/A/Part2.lean"]) == ["Mathlib", "Lib.G.Part2"]  # Y does not import X


def test_sections_headers_and_docstrings(tmp_path):
    res = run(make_lib(tmp_path))
    y = res.files["Lib/A/Part2.lean"]
    assert y.count("Copyright (c) 2026") == 1
    assert y.startswith(HEADER)
    assert "This file was written by" not in y
    assert "The items collected here were written by Claude (Anthropic's AI model)" in y
    assert "a generator written by Claude" in y
    assert "* `Lib.A.Y`: Lib 1.2: Y" in y
    assert "## Lib 1.2: Y" in y  # the item's heading, demoted, as a section docstring
    # the unclosed `noncomputable section` is closed before the item's section ends
    assert re.search(r"end Lib\n\nend\n\nend Y\n", y)
    assert y.index("section Y") < y.index("noncomputable section")


def test_private_clash_renamed_precisely(tmp_path):
    res = run(make_flat_lib(tmp_path))
    y = x = res.files["Lib/A.lean"]
    renames = {(r["item"], r["old"]): r["new"] for r in res.map["private_renames"]}
    assert renames[("Lib.A.Y", "Lib.helper")] == "helper_Y"
    assert renames[("Lib.A.X", "Lib.helper")] == "helper_X"
    assert "private theorem helper_Y : two = 2" in y
    assert "helper_Y.symm.symm" in y
    assert "@helper_Y" in y
    assert "Lib.helper_Y" in y
    assert "Other.helper" in y  # a different name, not renamed
    assert "-- helper in a comment stays" in y
    assert "theorem x_thm : helper_X = 1" in x


def test_no_rename_without_clash(tmp_path):
    src = make_flat_lib(tmp_path)
    (src / "Lib/A/Y.lean").write_text(item(["Lib.G.Two"], "Lib 1.2: Y", "namespace Lib\n\nend Lib"))
    res = run(src)
    assert res.map["modules"]["Lib.A.X"] == res.map["modules"]["Lib.A.Y"] == "Lib.A"
    assert res.map["private_renames"] == []
    assert "private def helper : Nat := base" in res.files["Lib/A.lean"]


def test_private_in_different_modules_not_renamed(tmp_path):
    res = run(make_lib(tmp_path))  # X and Y land in different layers of A
    assert res.map["private_renames"] == []


def test_standalone_exception(tmp_path):
    res = run(make_lib(tmp_path), standalone={"Lib.A.Y"})
    assert res.map["modules"]["Lib.A.Y"] == "Lib.A.Y"
    assert "Lib.A.Y" in imports_of(res.files["Lib.lean"])


def test_refuses_sorry(tmp_path):
    src = make_lib(tmp_path)
    (src / "Lib/A/Y.lean").write_text(
        item(["Lib.G.Two"], "Lib 1.2: Y", "namespace Lib\n\ntheorem bad : two = 3 := sorry\n\nend Lib")
    )
    with pytest.raises(ct.ConsolidateError, match="sorry"):
        run(src)


def test_cli_refuses_nonempty_out_and_writes_map(tmp_path):
    src = make_lib(tmp_path / "src")
    out = tmp_path / "out"
    out.mkdir()
    (out / "keep.txt").write_text("x")
    assert ct.main(["--lib", "Lib", "--src", str(src), "--out", str(out)]) == 1
    assert ct.main(["--lib", "Lib", "--src", str(src), "--out", str(out), "--force"]) == 0
    assert (out / "keep.txt").exists()
    mp = json.loads((out / "Lib.consolidation.json").read_text())
    assert set(mp["modules"]) == {"Lib.A.X", "Lib.A.Y", "Lib.G.Basic", "Lib.G.Two"}
    assert (out / "Lib/A/Part2.lean").exists()


def test_lexer_identifiers():
    toks = ct.lex("theorem h' : x.1 = «a b».c := by simp [Foo.bar] -- foo\n/- nested /- c -/ -/ 'a' \"s\"")
    kinds = [(t.kind, t.text) for t in toks]
    assert ("ident", "h'") in kinds
    assert ("ident", "Foo.bar") in kinds
    assert ("ident", "«a b».c") in kinds
    assert ("comment", "-- foo") in kinds
    assert ("char", "'a'") in kinds
    assert ("string", '"s"') in kinds
    assert any(k == "comment" and t.startswith("/- nested") for k, t in kinds)


def test_module_system_files_and_top_level_items(tmp_path):
    extra = {
        "Lib.lean": "import Lib.G.Basic\nimport Lib.A\nimport Lib.Bridge\n",
        "Lib/M/P.lean": HEADER + "module\n\npublic import Mathlib\n\n@[expose] public section\n\n/-!\n# P\n-/\n\n"
                        "namespace Lib\n\ndef p : Nat := 0\n\nend Lib\n",
        "Lib/M/Q.lean": HEADER + "module\n\npublic import Lib.M.P\n\n@[expose] public section\n\nnamespace Lib\n\n"
                        "def q : Nat := p\n\nend Lib\n",
        "Lib/Bridge.lean": item(["Lib.M.Q", "Lib.A"], "Bridge", "namespace Lib\n\ndef r : Nat := q\n\nend Lib"),
    }
    res = run(make_lib(tmp_path, extra))
    m = res.files["Lib/M.lean"]
    assert m.split("-/\n", 1)[1].startswith("module\n\npublic import Mathlib\n")
    assert "@[expose] public section" in m
    assert re.search(r"end Lib\n\nend\n\nend Q\n", m)  # the open public section is closed
    assert res.map["modules"]["Lib.Bridge"] == "Lib.Bridge"  # a top-level item keeps its module
    assert "import Lib.M" in res.files["Lib/Bridge.lean"]
    assert "Lib.Bridge" in imports_of(res.files["Lib.lean"])


def test_depth_split_puts_early_items_first(tmp_path):
    big = "namespace Lib\n\n" + "".join(f"def g{k} : Nat := {k}\n\n" for k in range(40)) + "end Lib"
    files = {
        "Lib.lean": "import Lib.A.X\nimport Lib.A.Y\nimport Lib.A.Z\n",
        "Lib/G/Basic.lean": item(["Mathlib"], "G basic", "namespace Lib\n\ndef base : Nat := 1\n\nend Lib"),
        "Lib/G/Big.lean": item(["Lib.G.Basic"], "G big", big),
        "Lib/A/X.lean": item(["Lib.G.Big"], "X", "namespace Lib\n\ndef x : Nat := g1\n\nend Lib"),
        "Lib/A/Y.lean": item(["Lib.G.Basic"], "Y", "namespace Lib\n\ndef y : Nat := base\n\nend Lib"),
        "Lib/A/Z.lean": item(["Lib.G.Basic"], "Z", "namespace Lib\n\ndef z : Nat := base\n\nend Lib"),
    }
    for rel, txt in files.items():
        (tmp_path / rel).parent.mkdir(parents=True, exist_ok=True)
        (tmp_path / rel).write_text(txt)
    book = run(tmp_path, max_lines=30, split_by="book").map["modules"]
    depth = run(tmp_path, max_lines=30).map["modules"]
    assert book["Lib.A.X"] == "Lib.A.Part1"  # book order: X first
    assert depth["Lib.A.Y"] == depth["Lib.A.Z"] == "Lib.A.Part1"  # ready early: only need G.Basic
    assert depth["Lib.A.X"] == "Lib.A.Part2"  # waits for G.Big


def test_docstring_after_open_is_lifted_and_standalone_kept_verbatim(tmp_path):
    src = make_flat_lib(tmp_path)
    y = (HEADER + "import Lib.G.Two\n\nopen Set\n\n/-!\n# Lib 1.2: Y\n\nProse.\n\n" + WHO + "\n-/\n\n"
         "namespace Lib\n\nend Lib\n")
    (src / "Lib/A/Y.lean").write_text(y)
    a = run(src).files["Lib/A.lean"]
    assert "This file was written by" not in a
    assert "## Lib 1.2: Y" in a
    assert a.index("## Lib 1.2: Y") < a.rindex("open Set")
    res = run(src, standalone={"Lib.A.Y"})
    assert res.files["Lib/A/Y.lean"] == y.replace("import Lib.G.Two", "import Lib.G")  # only imports change


def write(root: Path, files: dict[str, str]) -> Path:
    for rel, txt in files.items():
        (root / rel).parent.mkdir(parents=True, exist_ok=True)
        (root / rel).write_text(txt)
    return root


def two_items(tmp_path, x_body: str, y_body: str, y_imports=("Lib.G.Basic",)) -> Path:
    """Lib with a glossary item G.Basic and two independent items X, Y in directory A."""
    return write(tmp_path, {
        "Lib.lean": "import Lib.A\n",
        "Lib/A.lean": "import Lib.A.X\nimport Lib.A.Y\n",
        "Lib/G/Basic.lean": item(["Mathlib"], "G", "namespace Lib\n\ndef base : Nat := 1\n\nend Lib"),
        "Lib/A/X.lean": item(["Lib.G.Basic"], "X", "namespace Lib\n\n" + x_body + "\n\nend Lib"),
        "Lib/A/Y.lean": item(list(y_imports), "Y", "namespace Lib\n\n" + y_body + "\n\nend Lib"),
    })


def test_items_provenance_option(tmp_path):
    res = run(make_flat_lib(tmp_path), provenance="The items come from the raw import.")
    a = res.files["Lib/A.lean"]
    assert "The items come from the raw import. This file was assembled by" in a
    assert "The items collected here were written by" not in a


def test_preserved_umbrella_and_root_order(tmp_path):
    src = make_flat_lib(tmp_path)
    (src / "Lib.lean").write_text("import Lib.G\nimport Lib.A\n")
    umb = HEADER + "import Lib.G.Basic\nimport Lib.G.Two\n"
    (src / "Lib/G.lean").write_text(umb)
    res = run(src, no_merge={"Lib.G"})
    assert res.files["Lib/G.lean"] == umb  # an umbrella over unchanged files is kept byte for byte
    assert res.files["Lib/G/Basic.lean"] == (src / "Lib/G/Basic.lean").read_text()
    assert imports_of(res.files["Lib.lean"]) == ["Lib.G", "Lib.A"]
    assert res.map["umbrellas"]["Lib.G"] == ["Lib.G"]


def test_duplicate_theorem_with_same_statement_is_omitted(tmp_path):
    thm = "/-- doc -/\ntheorem dup : base = 1 := rfl"
    res = run(two_items(tmp_path, thm, thm + "\n\ntheorem useY : base = 1 := dup"))
    a = res.files["Lib/A.lean"]
    assert a.count("theorem dup :") == 1
    assert "`Lib.dup` is also declared, with the same statement, in `Lib.A.X`" in a
    assert "theorem useY : base = 1 := dup" in a
    [d] = res.map["dropped_duplicate_theorems"]
    assert (d["item"], d["kept_in"], d["action"]) == ("Lib.A.Y", "Lib.A.X", "omitted")


def test_duplicate_theorem_with_other_statement_keeps_last_public(tmp_path):
    x = "/-- first doc -/\ntheorem dup {n : Nat} : n = n := rfl\n\ntheorem useX : base = base := dup"
    y = "/-- second doc -/\ntheorem dup (n : Nat) : n = n := rfl"
    res = run(two_items(tmp_path, x, y))
    a = res.files["Lib/A.lean"]
    # the earlier copy becomes private to its item; the last copy stays public with the first doc comment
    assert "private theorem dup_X {n : Nat} : n = n := rfl" in a
    assert "theorem useX : base = base := dup_X" in a
    assert "/-- first doc -/\ntheorem dup (n : Nat) : n = n := rfl" in a
    assert "second doc" not in a


def test_capture_qualified_from_ilean(tmp_path):
    # X declares Lib.foo; Y meant a root `foo` and did not see X before; merged, Y would see Lib.foo
    src = two_items(tmp_path, "theorem foo : base = 1 := rfl", "theorem bar : True := foo")
    y = (src / "Lib/A/Y.lean").read_text()
    line = y[: y.index(":= foo")].count("\n")
    col = len(y[: y.index(":= foo")].split("\n")[-1]) + 3
    ilean = tmp_path / "ilean"
    (ilean / "Lib/A").mkdir(parents=True)
    (ilean / "Lib/A/Y.ilean").write_text(json.dumps({"version": 6, "module": "Lib.A.Y", "references": [
        [0, "Other", "foo"], {"definition": None, "usages": [[line, col, line, col + 3, "Lib.bar"]]}]}))
    res = run(src, ilean_dir=ilean)
    assert "theorem bar : True := _root_.foo" in res.files["Lib/A.lean"]
    assert res.map["qualified_captures"][0]["was"] == "foo"
    assert "theorem bar : True := foo" in run(src).files["Lib/A.lean"]  # without .ilean: unchanged


def test_private_instance_of_unimported_item_made_local(tmp_path):
    res = run(two_items(tmp_path, "private instance instX : Inhabited Nat := ⟨2⟩", "def y : Nat := 0"))
    assert "private local instance instX : Inhabited Nat" in res.files["Lib/A.lean"]
    res = run(two_items(tmp_path / "b", "private instance instX : Inhabited Nat := ⟨2⟩", "def y : Nat := 0",
                        y_imports=("Lib.A.X",)))
    assert "private instance instX" in res.files["Lib/A.lean"]  # Y imported X: left as it was
