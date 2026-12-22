"""Import discovery for generated content checks."""

from topology_by_example.content_lean import needed_hand_written_modules


def test_root_qualified_declarations_ignore_enclosing_namespace(tmp_path):
    path = tmp_path / "TopologyByExample" / "Theorems" / "Arithmetic.lean"
    path.parent.mkdir(parents=True)
    path.write_text(
        "namespace TopologyByExample.Arithmetic\n"
        "theorem _root_.TopologyByExample.Other.result : True := trivial\n"
        "instance _root_.TopologyByExample.Other.inst : Inhabited Unit := ⟨()⟩\n"
        "theorem localResult : True := trivial\n"
        "end TopologyByExample.Arithmetic\n"
    )
    for name in ("Other.result", "Other.inst", "Arithmetic.localResult"):
        assert needed_hand_written_modules(
            f"TopologyByExample.{name}", tmp_path, include_core_instances=False
        ) == ["TopologyByExample.Theorems.Arithmetic"]


def test_ending_noncomputable_section_preserves_enclosing_namespace(tmp_path):
    path = tmp_path / "TopologyByExample" / "Spaces" / "Bouquet.lean"
    path.parent.mkdir(parents=True)
    path.write_text(
        "namespace TopologyByExample.Bouquet\n"
        "noncomputable section\n"
        "def point : Unit := ()\n"
        "end\n"
        "@[expose] public noncomputable section More\n"
        "end More\n"
        "theorem split : True := trivial\n"
        "end TopologyByExample.Bouquet\n"
    )
    assert needed_hand_written_modules(
        "TopologyByExample.Bouquet.split", tmp_path, include_core_instances=False
    ) == ["TopologyByExample.Spaces.Bouquet"]


def test_triple_imports_select_the_lemma_and_the_corollary_shard(tmp_path):
    folder = tmp_path / "TopologyByExample" / "ForbiddenTriples"
    (folder / "Generated").mkdir(parents=True)
    ns = "TopologyByExample.ForbiddenTriples"
    for path, name in [("Games", "k6_1"), ("Generated/Exclusions0", "T017"),
                       ("Generated/Exclusions1", "T300")]:
        (folder / f"{path}.lean").write_text(
            f"namespace {ns}\ntheorem {name} : True := trivial\nend {ns}\n"
        )
    assert needed_hand_written_modules(f"@{ns}.k6_1 @{ns}.T017", tmp_path) == [
        f"{ns}.Games", f"{ns}.Generated.Exclusions0",
    ]
