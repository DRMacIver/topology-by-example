"""The Classic Six profile table and its relation to the checked rank lists."""

import pickle
import subprocess
from collections import Counter
from pathlib import Path

import pytest

from topology_by_example.classic_six import EXPORT, Ledger, read_lists
from topology_by_example.site.jscheck import node

ROOT = Path(__file__).resolve().parents[1]


def test_cached_site_restores_ledger_snapshot():
    ledger = Ledger(ROOT)
    restored = pickle.loads(pickle.dumps(ledger))
    assert isinstance(restored, Ledger)
    assert restored is not ledger
    assert vars(restored) == vars(ledger)


def test_partitions_and_orders():
    ledger = Ledger(ROOT)
    assert (len(ledger.rows), ledger.n_ch, ledger.n_gch) == (2854, 699, 304)
    rows = {r.rank: r for r in ledger.rows}
    assert len(rows) == len(ledger.rows)
    assert rows["01033023"].order == "ℵ₀ = c = L < 𝔠 < χ < d = w = |X|"
    assert rows["01222102"].status == rows["01011001"].status == "zfc"
    for code, row in rows.items():
        assert len(code) == 8 and code[0] == "0" and row.gap >= 0
        assert set(map(int, code)) == set(range(int(max(code)) + 1))
        assert (row.excluded == "ch") == (row.gap > 0)
        assert (row.excluded is None) == (row.status in {"zfc", "gch"})
    assert ledger.n_witnesses == 2854
    assert Counter(r.excluded for r in ledger.rows if r.excluded_sch) == {"gch": 20, "ch": 12}
    assert ledger.statuses["single"] == 28 and ledger.statuses["double"] == 4
    assert Counter(r.problem for r in ledger.rows if r.problem) == {
        "TBE-OP-11191": 1, "TBE-OP-11192": 32,
    }
    assert rows["01122102"].problem == "TBE-OP-11191"
    assert ledger.n_sch == 2822
    assert sum(r.excluded_sch for r in ledger.rows) == 32
    assert all(r.status in {"single", "double"} for r in ledger.rows if r.excluded_sch)
    assert ledger.below == 384
    bounded = [r for r in ledger.rows if max(r.rank[2:]) <= r.rank[1]]
    assert len(bounded) == 767
    assert all(r.status in {"large", "zfc"} for r in bounded)


def test_simultaneous_bounds():
    ledger = Ledger(ROOT)
    assert ledger.together() == ledger.together("ch") == 303
    assert ledger.together("gch") == 304
    assert ledger.together("large") == 1315
    assert ledger.together("ch", "power") == 622
    assert ledger.together("large", "power") == 1841
    assert ledger.together("plateau") == 2759
    assert ledger.together("spectrum") == 2822
    assert ledger.together("spectrum", "single") == 2850
    assert ledger.together("spectrum", "double") == 2854
    for args in [("spectrum", "ch"), ("double", "sch"), ("gch", "scale"), ("gch", "power"), ("large", "ch"), ("mixed", "ch"),
                 ("plateau", "ch"), ("other",)]:
        with pytest.raises(ValueError):
            ledger.together(*args)


def test_corrupt_exports(tmp_path):
    src = (ROOT / EXPORT).read_text()
    dest = tmp_path / "cardinal-ranks.tsv"
    for bad in [src.replace("01222102", "0122210", 1), src.replace("chCandidates", "unknown"),
                src.replace("01222102", "99999999", 1), src + src]:
        dest.write_text(bad)
        with pytest.raises(ValueError):
            read_lists(dest)


def test_profile_filter():
    if not node():
        pytest.skip("Node.js unavailable")
    source = ROOT / "src/topology_by_example/site/static/site.js"
    subprocess.run([node(), "-e", """
        const f = require(process.argv[1]).profileMatches;
        const assert = require('node:assert/strict');
        const args = {left: 3, right: 6, code: '0103', levels: '0', kind: 'zfc', relation: '>'};
        const match = options => f('01033023', 'zfc', {...args, ...options});
        assert(match({}));
        assert(!match({excluded: 'sch'}));
        assert(f('01033023', 'zfc', {...args, excluded: 'gch'}, 'ch gch sch'));
        assert(match({code: '', levels: '', kind: '', relation: ''}));
        for (const bad of [{code:'103'}, {levels:'1'}, {kind:'large'}, {relation:'≤'}])
          assert(!match(bad));
        assert(match({left:4, relation:'≥'}));
        assert(match({left:4, right:3, relation:'='}));
    """, str(source)], check=True)
