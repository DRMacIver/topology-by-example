"""Check each installed study directly against the catalogue and SAT."""

import re
from pathlib import Path
import pytest
import yaml
from topology_by_example.content import CONTENT_DIR, load_content
from topology_by_example.mathlib_crosswalk import LEAN_DIR
from topology_by_example.sparse_studies import selected_inventory, word
from topology_by_example.study_replay import replay


pytestmark = pytest.mark.integration
ROOT = Path(__file__).parents[1]
STUDY = "connectedness-separation-covering"


@pytest.fixture(scope="module")
def sparse_content():
    return load_content(CONTENT_DIR)


def test_selected_witnesses_match_exact_candidate_projection(sparse_content):
    for study in sparse_content.slices.values():
        if not study.sparse:
            continue
        table = study.sparse.manifest
        assert not study.lean and table["external_sat"]
        report = replay(sparse_content, study)
        assert report.candidates == set(study.sparse.candidates)
        assert report.unconditional == set(study.sparse.witnesses)
        assert report.conditional.isdisjoint(report.unconditional)
        assert len(report.missing | report.conditional) == table["unresolved_candidate_count"]
        inventory = selected_inventory(table)
        assert [word(row["pattern"]) for row in inventory["rows"]] == sorted(report.unconditional)
    spec = yaml.safe_load((ROOT / "notes/connectedness-separation-study/study.yaml").read_text())
    assert spec["properties"] == list(sparse_content.slices[STUDY].properties)


def test_compact_construction_premises(sparse_content):
    """Check the hypotheses of the four hand-written compact Hausdorff arguments."""
    from topology_by_example.compact_profiles import construction_words
    from topology_by_example.profile_dag import _collect_study_witness_bits

    study = sparse_content.slices["compact-hausdorff"]
    directory = LEAN_DIR / "TopologyByExample/StudyCertificates"
    source = (directory / "CompactLaws.lean").read_text()
    flags = source.split("def studyProperty", 1)[1].split("![", 1)[1].split("]", 1)[0]

    def normal(s):
        return "".join(s.replace("TopologyByExample.", "").replace("TopologicalSpace.", "")
                       .replace("Cardinal.continuum", "𝔠").split())

    assert normal(flags) == normal(",".join(sparse_content.properties[p].lean for p in study.properties))
    partners = re.findall(r"^  \| \.\w+ => (\d+)$", source, re.M)
    assert len(partners) == 12
    assert set(map(int, partners)) <= set(study.sparse.witnesses)

    with pytest.raises(ValueError, match="partners"):
        construction_words(study.sparse.candidates, set())
    with pytest.raises(ValueError, match="violates Compatible"):
        construction_words({1: "1" + "0" * 27}, set(study.sparse.witnesses))

    # The four construction theorems provide ten more profiles. Count them
    # against the current witnesses, independently of inventory order.
    extra = (directory / "CompactExtraProfiles.lean").read_text()
    statements = [extra.split("theorem " + name + " :", 1)[1].split(":=", 1)[0]
                  for name in ("ray_profiles", "cone_profiles", "tree_profiles", "product_profile")]
    words = {int(n) for s in statements for n in re.findall(r"bits (\d+) ∈ realisedRows", s)}
    assert len(words) == 10 and words <= set(study.sparse.candidates)
    assert construction_words(study.sparse.candidates, set(study.sparse.witnesses)) == words
    zfc, guarded = _collect_study_witness_bits(sparse_content, study.properties, study.ambient)
    assert zfc == words | set(study.sparse.witnesses)
    assert len(zfc) >= 189 and zfc.isdisjoint(guarded)
