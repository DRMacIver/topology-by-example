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
