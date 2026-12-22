"""Families of spaces and their members, on a synthetic toy family added to a copy of the fixture
tests/fixtures/content (toy data only)."""

import functools
import json
import os
import re
import shutil
from pathlib import Path

import pytest
from test_site import leanify

from topology_by_example.content import (applicable_family_values, condition_closure, grid, inherited_values,
                                         load_content, space_row, validate_content, witness_only)
from topology_by_example.catalogue import families
from topology_by_example.site import build_site

FIXTURE = Path(__file__).parent / "fixtures" / "content"

FAMILY = """---
name: Toy family
parameters: a toy set $X$
conditions:
  - {id: big, statement: "$X$ is big", lean: Big X}
  - id: huge
    statement: "$X$ is huge"
    lean: Huge X
    implies: [big]
    implies_proof: "Toy.big_of_huge h_huge"
lean:
  binders: "(X : Type u)"
  space: Toy X
forms: {subject: a toy family space}
---
## Definition

The toy family, one space for each toy set.
"""

VALUES = {
    "alpha.md": "---\nproperty: alpha\nvalue: true\nwhen: [big]\nstatus: proved\n---\nToy proof for big sets.\n",
    "not-gamma.md": "---\nproperty: gamma\nvalue: false\nstatus: proved\n---\nToy proof for every toy set.\n",
}

RESULT = """---
name: A toy result
status: proved
when: [huge]
---
## Statement

Every huge toy set is toy.

## Proof

Toy. $\\blacksquare$
"""

MEMBER_A = """---
name: Huge member
family: toy-family
hypothesis: [huge]
witness: {X: HugeToy}
example: a huge toy set
construction: base
---
## Definition

The toy family on a huge set. See [the toy result](../../families/toy-family/results/toy-result.md) and
[the alpha value](../../families/toy-family/values/alpha.md).
"""

MEMBER_B = """---
name: Plain member
family: toy-family
hypothesis: []
witness: {X: PlainToy}
example: a plain toy set
construction: base
---
## Definition

The toy family on a plain set.
"""

OWN = "---\nvalue: false\nstatus: proved\n---\nToy proof for the plain example.\n"


def make_family(root: Path) -> Path:
    f = root / "families" / "toy-family"
    (f / "values").mkdir(parents=True)
    (f / "results").mkdir()
    (f / "index.md").write_text(FAMILY)
    for name, text in VALUES.items():
        (f / "values" / name).write_text(text)
    (f / "results" / "toy-result.md").write_text(RESULT)
    a = root / "spaces" / "mem-a"
    a.mkdir()
    (a / "index.md").write_text(MEMBER_A)
    b = root / "spaces" / "mem-b"
    b.mkdir()
    (b / "index.md").write_text(MEMBER_B)
    (b / "alpha.md").write_text(OWN)
    (b / "beta.md").write_text(OWN)
    # a link to a member from another space's prose
    s001 = root / "spaces" / "s001" / "index.md"
    s001.write_text(s001.read_text() + "\nCompare [the huge member](../mem-a/index.md).\n")
    return root


@pytest.fixture()
def fam(tmp_path) -> Path:
    root = tmp_path / "content"
    shutil.copytree(FIXTURE, root)
    return make_family(root)


_BG_FAM_FUNCS: dict[str, object] = {}
_BG_FAM_RESULTS: dict[str, tuple[bool, str]] | None = None


def _bg_fam_test(fn):
    _BG_FAM_FUNCS[fn.__name__] = fn

    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        if _BG_FAM_RESULTS is not None and fn.__name__ in _BG_FAM_RESULTS:
            ok, err = _BG_FAM_RESULTS[fn.__name__]
            if not ok:
                raise AssertionError(err)
            return None
        return fn(*args, **kwargs)

    return wrapper


@pytest.fixture(scope="module", autouse=True)
def _parallel_fam_tests(request, tmp_path_factory):
    global _BG_FAM_RESULTS
    selected = [
        item.originalname
        for item in request.session.items
        if item.fspath.basename == "test_families.py" and item.originalname in _BG_FAM_FUNCS
    ]
    n_workers = min(4, os.process_cpu_count() or 1)
    if (
        len(selected) < 4
        or n_workers < 2
        or not hasattr(os, "fork")
        or os.environ.get("PYTEST_XDIST_WORKER")
    ):
        _BG_FAM_RESULTS = None
        yield
        return

    import traceback as _tb

    base = tmp_path_factory.mktemp("fam_par")
    buckets = [selected[i::n_workers] for i in range(n_workers)]
    children = []
    for wi, names in enumerate(buckets):
        if not names:
            continue
        r_fd, w_fd = os.pipe()
        pid = os.fork()
        if pid == 0:
            os.close(r_fd)
            out = {}
            for name in names:
                try:
                    tdir = base / f"w{wi}_{name}"
                    tdir.mkdir(parents=True, exist_ok=True)
                    root = tdir / "content"
                    shutil.copytree(FIXTURE, root)
                    make_family(root)
                    _BG_FAM_FUNCS[name](root, tdir)
                    out[name] = [True, ""]
                except BaseException:
                    out[name] = [False, _tb.format_exc()]
            payload = json.dumps(out).encode("utf-8")
            view = memoryview(payload)
            while view:
                n = os.write(w_fd, view)
                view = view[n:]
            os.close(w_fd)
            os._exit(0)
        os.close(w_fd)
        children.append((pid, r_fd, names))
    results: dict[str, tuple[bool, str]] = {}
    for pid, r_fd, names in children:
        parts = []
        while data := os.read(r_fd, 65536):
            parts.append(data)
        os.close(r_fd)
        _, status = os.waitpid(pid, 0)
        raw = b"".join(parts).decode("utf-8", errors="replace")
        try:
            for k, v in json.loads(raw).items():
                results[k] = (v[0], v[1])
        except Exception:
            for k in names:
                results[k] = (False, raw or f"worker exited with status {status}")
    _BG_FAM_RESULTS = results
    try:
        yield
    finally:
        _BG_FAM_RESULTS = None


def test_loading_and_inheritance(fam):
    c = load_content(fam)
    assert validate_content(c) == []
    f = c.families["toy-family"]
    assert list(f.conditions) == ["big", "huge"] and set(f.values) == {"alpha", "not-gamma"}
    assert c.members("toy-family") == ["mem-a", "mem-b"]
    assert condition_closure(f, ["huge"]) == {"huge": None, "big": "huge"}
    # the member's Lean type is the family's space at the witness
    assert c.spaces["mem-a"].lean == {"type": "Toy HugeToy"}
    # huge implies big, so mem-a takes both values; mem-b (no condition) only the unconditional one
    assert {p: v.key for p, v in inherited_values(c, "mem-a").items()} == {
        "alpha": "toy-family/alpha", "gamma": "toy-family/not-gamma"}
    assert [v.key for v in applicable_family_values(c, "mem-b")] == ["toy-family/not-gamma"]
    row = space_row(c, "mem-a")
    assert row.derivations["alpha"].asserted and row.derivations["alpha"].family == "toy-family/alpha"
    assert row.derivations["beta"].theorem == "alpha-implies-beta"  # follows by the theorems
    assert row.derivations["gamma"].family == "toy-family/not-gamma"


def test_witness_only_values(fam):
    c = load_content(fam)
    # mem-a's row rests only on family values: it holds for every huge toy set
    assert witness_only(c, "mem-a") == set()
    # mem-b's own value files are about its witness
    assert witness_only(c, "mem-b") == {"alpha", "beta"}
    cells = {(x.space, x.property): x for x in grid(c)}
    assert not cells[("mem-a", "alpha")].witness_only and cells[("mem-b", "alpha")].witness_only
    assert not cells[("mem-b", "gamma")].witness_only  # from the family
    assert not cells[("s001", "beta")].witness_only  # not a member


def test_validation(fam):
    # a member's own value for a property the family gives
    (fam / "spaces" / "mem-a" / "gamma.md").write_text(OWN)
    # two family values for one property that both apply
    (fam / "families" / "toy-family" / "values" / "alpha-huge.md").write_text(
        "---\nproperty: alpha\nvalue: true\nwhen: [huge]\nstatus: proved\n---\nToy.\n")
    # an unknown condition and a witness without the family's parameter
    (fam / "spaces" / "mem-b" / "index.md").write_text(
        MEMBER_B.replace("hypothesis: []", "hypothesis: [tiny]").replace("{X: PlainToy}", "{Y: PlainToy}"))
    problems = "\n".join(validate_content(load_content(fam)))
    assert "the family already gives this value (toy-family/not-gamma)" in problems
    assert "several family values apply to alpha: toy-family/alpha-huge, toy-family/alpha" in problems
    assert "hypothesis names unknown condition 'tiny'" in problems
    assert "the witness must give exactly the family's parameters (X)" in problems


def test_member_fields_are_for_members(fam):
    p = fam / "spaces" / "s001" / "index.md"
    p.write_text(p.read_text().replace("construction: base", "construction: base\nhypothesis: []"))
    assert any("'hypothesis' is for a member of a family" in x for x in validate_content(load_content(fam)))


def test_lean_check(fam):
    c = load_content(leanify(fam))
    claims = list(families(c))
    assert any(r["target"] == ["topology", "Toy X"] for r in claims)
    assert any(r["vars"][-1] == ["inst", "h_huge", "Huge X"] and r["target"] == "Big X"
               for r in claims if r["vars"])
    assert any(r["proof"] == "Toy.decl" and r["target"] == ["at", "ToyAlpha X", "Toy X"] for r in claims)
    assert any(r["target"] == ["assign", "Huge X", "X", "HugeToy"] for r in claims)


@_bg_fam_test
def test_site_family_page(fam, tmp_path):
    built = build_site(tmp_path / "site", leanify(fam), with_sources=False)
    out = built.out
    assert not (out / "spaces" / "mem-a.html").exists()  # a member has no page of its own
    page = (out / "families" / "toy-family.html").read_text(encoding="utf-8")
    for anchor in ("m-mem-a", "m-mem-b", "m-mem-a-p-alpha", "m-mem-b-p-gamma", "v-alpha", "v-not-gamma",
                   "r-toy-result", "members-h"):
        assert f'id="{anchor}"' in page, anchor
    # the members' rows side by side, the property where they differ marked
    table = re.search(r'<table class="detail family-members">.*?</table>', page, re.S).group(0)
    assert re.search(r'<tr class="differs"><th scope="row"><a [^>]*>Alpha</a>', table)
    assert "Gamma" in table and table.count('class="differs"') == 2  # alpha and beta differ, gamma does not
    # the inherited value points at the family's proof; the plain member's own values are marked
    sec_a = page[page.index('id="m-mem-a-p-alpha"'):]
    assert "Proved for every space of the family when" in sec_a[:2000] and "#v-alpha" in sec_a[:2000]
    assert "shown for this example only" in page[page.index('id="m-mem-b"'):]
    # links to a member go to its section; grid-data.js includes each member with its section href
    s001 = (out / "spaces" / "s001.html").read_text(encoding="utf-8")
    assert 'href="../families/toy-family.html#m-mem-a"' in s001
    gdata = json.loads((out / "static" / "grid-data.js").read_text(encoding="utf-8")[len("window.TBX_GRID = "):-2])
    assert any(s["i"] == "mem-a" and s["u"] == "families/toy-family.html#m-mem-a" for s in gdata["spaces"])
    spaces = (out / "spaces" / "index.html").read_text(encoding="utf-8")
    assert 'href="../families/toy-family.html"' in spaces and 'href="../families/toy-family.html#m-mem-b"' in spaces
    index = json.loads((out / "static" / "search-index.js").read_text(encoding="utf-8")[len("window.TBX_SEARCH = "):-2])
    hrefs = {(x["k"], x["h"]) for x in index}
    assert ("Space, in the family “Toy family”", "families/toy-family.html#m-mem-a") in hrefs
    assert ("Family of spaces", "families/toy-family.html") in hrefs
    # the result is cited from the member's description
    res = page[page.index('id="r-toy-result"'):]
    assert "Used in:" in res[:3000]
    # the order: description, results, the members side by side, the family's values, the members
    order = [page.index(f'id="{a}"') for a in ("results-h", "members-h", "values-h", "m-mem-a")]
    assert order == sorted(order)
    # each value headed by what it states, those for the whole family first
    heads = re.findall(r'<h4 id="v-[a-z-]+-h">(.*?)</h4>', page, re.S)
    assert [re.sub(r"<[^>]+>", "", h).strip() for h in heads] == ["Not gamma", "Alpha when \\(X\\) is big"]
    # the values for every space, then those under conditions, under headings of their own
    assert re.findall(r'<h3 id="values-\d-h">(.*?)</h3>', page) == ["For every space of the family", "Under conditions"]
    # the members table: each column headed by its example, the name and condition in a title
    assert re.search(r'<th scope="col" title="Huge member: X is huge"><a href="#m-mem-a">A huge toy set</a></th>',
                     table)
    # a member's section leads with its condition, its example and how it differs from the others
    sec = page[page.index('id="m-mem-a"'):page.index('id="m-mem-b"')]
    assert "Stands for every space of the family such that" in sec and "a huge toy set" in sec
    assert "Unlike Plain member, it is alpha and beta." in re.sub(r"<[^>]+>", "", sec)
    assert sec.index("member-contrast") < sec.index('id="m-mem-a-row-h"') < sec.index('id="m-mem-a-details-h"')
    # siblings are compared above, not among the spaces most like it
    assert 'id="m-mem-a-similar-h"' not in sec or "#m-mem-b" not in sec[sec.index('id="m-mem-a-similar-h"'):]
    # the description of the family, on the family's own page, is not listed as using a result
    assert "the description of the family" not in page


@_bg_fam_test
def test_publishing_build_leaves_out_unverified_family_values(fam, tmp_path):
    root = leanify(fam, keep=("families/toy-family/values/alpha.md",))
    built = build_site(tmp_path / "site", root, with_sources=False)
    assert ("toy-family/alpha", "status proved") in built.exclusions.values
    # Both carriers remain listed, but the missing family value and its derived
    # consequences must not become known facts about mem-a.
    assert "mem-a" in built.site.c.spaces and "mem-b" in built.site.c.spaces
    assert built.site.cell[("mem-a", "alpha")].value == "unknown"
    assert built.site.cell[("mem-a", "beta")].value == "unknown"
    assert built.site.cell[("mem-a", "gamma")].value == "false"
    assert "alpha" not in inherited_values(built.site.c, "mem-a")
    page = (built.out / "families" / "toy-family.html").read_text(encoding="utf-8")
    assert 'id="m-mem-b"' in page and 'id="m-mem-a"' in page and 'id="v-alpha"' not in page
    assert "Toy proof for big sets" not in page and "Currently unknown" in page


@_bg_fam_test
def test_member_order(fam, tmp_path):
    """Members are listed by their ``order`` (then by name) everywhere: the family's members, its
    table's columns and sections, and the grid."""
    c = load_content(fam)
    assert c.members("toy-family") == ["mem-a", "mem-b"]  # no order: by name ("Huge" < "Plain")
    for sid, n in (("mem-a", 2), ("mem-b", 1)):
        p = fam / "spaces" / sid / "index.md"
        p.write_text(p.read_text().replace("construction: base", f"construction: base\norder: {n}"))
    c = load_content(fam)
    assert validate_content(c) == []
    assert c.members("toy-family") == ["mem-b", "mem-a"]
    out = build_site(tmp_path / "site", leanify(fam), with_sources=False).out
    page = (out / "families" / "toy-family.html").read_text(encoding="utf-8")
    assert page.index('id="m-mem-b"') < page.index('id="m-mem-a"')
    head = re.search(r'<table class="detail family-members">.*?</thead>', page, re.S).group(0)
    assert head.index("Plain member") < head.index("Huge member")
    gdata = json.loads((out / "static" / "grid-data.js").read_text(encoding="utf-8")[len("window.TBX_GRID = "):-2])
    sids = [s["i"] for s in gdata["spaces"]]
    assert sids.index("mem-b") < sids.index("mem-a")
    # two members may not share a position
    p = fam / "spaces" / "mem-a" / "index.md"
    p.write_text(p.read_text().replace("order: 2", "order: 1"))
    assert any("two members of the family have the same 'order'" in x for x in validate_content(load_content(fam)))
    p.write_text(p.read_text().replace("order: 1", "order: first"))
    assert any("'order' must be an integer" in x for x in validate_content(load_content(fam)))


@_bg_fam_test
def test_hypothesis_phrase_and_restated_condition(fam, tmp_path):
    """A member's ``hypothesis_phrase`` is shown wherever its condition is (and for family values under
    exactly its hypothesis); a family value that restates its condition is headed
    without the circular "when"."""
    from topology_by_example.content import hypothesis_text

    a = fam / "spaces" / "mem-a" / "index.md"
    a.write_text(a.read_text().replace("hypothesis: [huge]", 'hypothesis: [huge]\nhypothesis_phrase: "$X$ is enormous"'))
    (fam / "families" / "toy-family" / "values" / "not-beta.md").write_text(
        "---\nproperty: beta\nvalue: true\nwhen: [huge]\nstatus: proved\n---\nToy proof for huge sets.\n")
    f = fam / "families" / "toy-family" / "index.md"
    f.write_text(f.read_text().replace("lean: Big X}", "lean: Big X, property: alpha}"))
    c = load_content(fam)
    assert validate_content(c) == []
    assert c.families["toy-family"].conditions["big"].property == ("alpha", True)
    assert hypothesis_text(c, "mem-a") == "$X$ is enormous"
    assert hypothesis_text(c, "mem-b") == "no condition"
    out = build_site(tmp_path / "site", leanify(fam), with_sources=False).out
    page = (out / "families" / "toy-family.html").read_text(encoding="utf-8")
    table = re.search(r'<table class="detail family-members">.*?</table>', page, re.S).group(0)
    assert re.search(r'title="Huge member: X is enormous"', table)
    heads = [re.sub(r"<[^>]+>", "", h).strip() for h in re.findall(r'<h4 id="v-[a-z-]+-h">(.*?)</h4>', page, re.S)]
    # alpha restates the condition big (no "when"); beta is under exactly mem-a's hypothesis (its phrase)
    assert heads == ["Not gamma", "Alpha", "Beta when \\(X\\) is enormous"]
    sec = page[page.index('id="v-alpha"'):page.index('id="v-not-beta"')]
    assert re.search(r"The condition that .*X.* is big says exactly that the space is alpha\.", sec)
    # the family page's legend says where values are proved
    assert "Values are proved once for the whole family" in page and "Each space page proves" not in page
    # a condition's property must exist
    f.write_text(f.read_text().replace("property: alpha}", "property: \"~nosuch\"}"))
    assert any("condition big names unknown property 'nosuch'" in x for x in validate_content(load_content(fam)))


@_bg_fam_test
def test_member_as_argument_named_by_its_example(fam, tmp_path):
    """A space built from a member is built from the member's example: the construction line (in
    words, from the operator's ``phrase``), the spaces list, a formula and a reason naming the
    argument all name the member by its ``example_name``, linked to its section; without one, by the
    member's own name."""
    a = fam / "spaces" / "mem-a" / "index.md"
    a.write_text(a.read_text().replace("example: a huge toy set", "example: a huge toy set\n"
                                       "example_name: the huge toy example"))
    (fam / "spaces" / "built").mkdir()
    (fam / "spaces" / "built" / "index.md").write_text(
        "---\nname: Built toy\nconstruction:\n  operator: sum\n  args: [mem-a, s001]\nlean: null\n---\nToy sum.\n")
    op = fam / "operators" / "sum.md"
    op.write_text(op.read_text().replace("arity: 2", 'arity: 2\nphrase: "the toy sum of {arg1} and {arg2}"'))
    c = load_content(fam)
    assert validate_content(c) == []
    assert c.spaces["mem-a"].example_name == "the huge toy example"
    res = build_site(tmp_path / "site", leanify(fam), with_sources=False)
    page = (res.out / "spaces" / "built.html").read_text(encoding="utf-8")
    line = re.search(r"<dt>Construction</dt><dd>(.*?)</dd>", page).group(1)
    assert line.startswith('The <a href="../constructions/sum.html">toy sum</a> of '
                           '<a href="../families/toy-family.html#m-mem-a">the huge toy example</a> and ')
    assert "Huge member" not in line
    # a reason that names the summand names the example
    assert re.search(r'<a href="#p-gamma">Because the huge toy example is not gamma</a>', page)
    spaces = (res.out / "spaces" / "index.html").read_text(encoding="utf-8")
    assert re.search(r'Built toy</a><span class="item-note">, the <a [^>]*>toy sum</a> of <a [^>]*>the huge toy '
                     r'example</a>', spaces)
    # in a formula: without its article, capitalised; a bare member keeps its own name
    assert ">Huge toy example</a> ⊔ " in str(res.site.expr_html(("sum", ["mem-a", "s001"]), ""))
    assert ">Huge member</a>" in str(res.site.expr_html("mem-a", ""))
    # without example_name, the member's subject; without phrase, "the <name> of ..."
    a.write_text(a.read_text().replace("example_name: the huge toy example\n", "forms: {subject: the huge member}\n"))
    op.write_text(op.read_text().replace('phrase: "the toy sum of {arg1} and {arg2}"\n', ""))
    res = build_site(tmp_path / "site2", leanify(fam), with_sources=False)
    page = (res.out / "spaces" / "built.html").read_text(encoding="utf-8")
    line = re.search(r"<dt>Construction</dt><dd>(.*?)</dd>", page).group(1)
    assert line.startswith('The <a href="../constructions/sum.html">disjoint sum</a> of '
                           '<a href="../families/toy-family.html#m-mem-a">the huge member</a> and ')
    # the fields are checked: example_name is a member's; phrase names every argument
    s = fam / "spaces" / "s001" / "index.md"
    s.write_text(s.read_text().replace("construction: base", "construction: base\nexample_name: the toy"))
    assert any("'example_name' is for a member" in x for x in validate_content(load_content(fam)))
    op.write_text(op.read_text().replace("arity: 2", 'arity: 2\nphrase: "the toy sum of {arg1}"'))
    assert any("'phrase' must be" in x for x in validate_content(load_content(fam)))


@_bg_fam_test
def test_space_groups_list_families(fam, tmp_path):
    """In ``space-groups.yaml`` a family stands for its members (kept together, in member order); a
    member may not be listed by itself."""
    (fam / "space-groups.yaml").write_text("- {id: toys, name: Toys, spaces: [toy-family, s001]}\n")
    c = load_content(fam)
    assert validate_content(c) == []
    res = build_site(tmp_path / "site", leanify(fam), with_sources=False)
    assert res.site.space_groups[0][1] == ["mem-a", "mem-b", "s001"]
    spaces_html = (res.out / "spaces" / "index.html").read_text(encoding="utf-8")
    body = spaces_html[spaces_html.index('id="sl-toys"'):spaces_html.index('id="sl-other"')]
    assert body.index("toy-family.html") < body.index("#m-mem-a") < body.index("#m-mem-b") < body.index("s001")
    (fam / "space-groups.yaml").write_text("- {id: toys, name: Toys, spaces: [mem-a]}\n")
    assert any("'mem-a' is a member of the family 'toy-family': list the family" in x
               for x in validate_content(load_content(fam)))


@_bg_fam_test
def test_side_condition_restating_its_condition(fam, tmp_path):
    """A family condition may say a side condition of the space (``property: nonempty``): a value of
    that side condition under it alone is headed without the circular "when"."""
    (fam / "conditions.yaml").write_text(
        "- {id: nonempty, lean: Nonempty X, forms: {adjective: nonempty, predicate: is nonempty, "
        "negation: is empty, plural: are nonempty, plural_negation: are empty}}\n")
    f = fam / "families" / "toy-family" / "index.md"
    f.write_text(f.read_text().replace("conditions:\n", "conditions:\n"
                                       "  - {id: inhabited, statement: \"$X$ is nonempty\", lean: Nonempty X, "
                                       "property: nonempty}\n"))
    (fam / "families" / "toy-family" / "values" / "nonempty.md").write_text(
        "---\ncondition: nonempty\nvalue: true\nwhen: [inhabited]\nstatus: proved\n---\nBy hypothesis.\n")
    c = load_content(fam)
    assert validate_content(c) == []
    out = build_site(tmp_path / "site", leanify(fam), with_sources=False).out
    page = (out / "families" / "toy-family.html").read_text(encoding="utf-8")
    sec = page[page.index('id="v-nonempty"'):]
    assert re.search(r'<h4 id="v-nonempty-h">Nonempty </h4>', sec)
    assert re.search(r"The condition that .*X.* is nonempty says exactly that the space is nonempty\.", sec)
    # only positively
    f.write_text(f.read_text().replace("property: nonempty}", 'property: "~nonempty"}'))
    assert any("a side condition (nonempty) is named positively" in x for x in validate_content(load_content(fam)))


@_bg_fam_test
def test_one_member_family_page(fam, tmp_path):
    """A family with one space in the grid: the page speaks of that one space (no comparing of
    columns, no "Unlike ...", no "other spaces of its family"), and the grid closes the family's
    block after its last member, so that a space listed next is not read as one of its members."""
    shutil.rmtree(fam / "spaces" / "mem-b")
    (fam / "space-groups.yaml").write_text("- {id: toys, name: Toys, spaces: [toy-family, s001]}\n")
    out = build_site(tmp_path / "site", leanify(fam), with_sources=False).out
    page = (out / "families" / "toy-family.html").read_text(encoding="utf-8")
    text = re.sub(r"<[^>]+>", "", page)
    assert "The space of the family in the grid" in text
    assert "The grid has one space for this family." in text
    assert "Rows where they differ" not in text and "Each column" not in text
    assert "for its space in the grid" in text and "the space above takes its values from here" in text
    assert "the family’s space in the grid inherits" in text and "each space of the family in the grid" not in text
    assert "Unlike" not in text and "other spaces of its family" not in text
    gdata = json.loads((out / "static" / "grid-data.js").read_text(encoding="utf-8")[len("window.TBX_GRID = "):-2])
    assert any(s["i"] == "mem-a" and s["u"] == "families/toy-family.html#m-mem-a" for s in gdata["spaces"])
    spaces = (out / "spaces" / "index.html").read_text(encoding="utf-8")
    assert '<li class="family-entry"' in spaces
