import json, collections, tempfile
from pathlib import Path
from topology_by_example.remaining import _load_with_staged_theory, CONTENT_DIR, STAGING_DIR
from topology_by_example.frontier import load_sources
r = json.load(open("../results.json"))
pb = load_sources().pibase
with tempfile.TemporaryDirectory() as tmp:
    c = _load_with_staged_theory(CONTENT_DIR, STAGING_DIR, Path(tmp))
    nopb = []
    for t in c.theorems.values():
        if t.kind != "implication" or t.cross_ids.get("pi-base"): continue
        miss = [p for p, _ in t.forbidden() if not (c.properties[p].pibase_literal)]
        if miss: nopb.append((t.id, miss))
    names = {s: c.spaces[s].name for s in c.spaces}
snap = open("data/sources/pi-base/snapshot.yaml").read()
A, B, D, T, C, E = r["A"], r["B"], r["D"], r["traits_to_add"], r["C"], r["E"]
def lit(a):  # pi-Base literal in words
    return f"{a['pb_prop_name']} = {'true' if a['pb_expected'] else 'false'}"
def ours(a): return f"{a['prop']} = {'true' if a['ours'] else 'false'}"
out = []
w = out.append
W = {k: sum(1 for a in A if a["where"] == k) for k in ("published", "staged")}
spaces_A = {k: len({(a["space"]) for a in A if a["where"] == k}) for k in ("published", "staged")}
addn = {k: sum(len(t["add"]) for t in T if t["where"] == k and t["add"]) for k in ("published", "staged")}
nf = [x for x in C if not x["follows"]]
fol = [x for x in C if x["follows"]]
pbspaces_with_pb = None
w("# What do we have that π-Base lacks?\n")
w("Snapshot analysed: `git archive HEAD` of this repository (published = the 126 rows of `content/`; staged = the 57 batch-3 rows of `staging/`, with `staging/theory/` loaded on top, as `remaining` does). "
  "The pinned π-Base snapshot is commit `3e5220e8b1f35e3e48556b3ed31d2871dbfcec48` of pi-base/data, dated 2026-11-28 (imported 2026-11-29): 251 properties, 227 spaces, 948 theorems, 2146 asserted traits. "
  "**π-Base may have changed since**; nothing here has been checked against the live site. "
  "Values of ours are those derived by `content.space_row` with status `lean`; π-Base values are asserted or deduced by its engine (`pibase.PiBase.deduce`). "
  "Scripts: `analyse.py`, `analyse2.py`, `sanity.py`, `mkreport.py` in this directory; machine-readable output `results.json`.\n")
w("## Summary\n")
w(f"- **A. Values π-Base lacks:** {len(A)} cells (published {W['published']} on {spaces_A['published']} rows; staged {W['staged']} on {spaces_A['staged']} rows) where we have a Lean-status true/false and π-Base has no value, asserted or deduced. "
  f"{sum(1 for a in A if a['main'])} of them are main properties, {sum(1 for a in A if not a['main'])} secondary. "
  f"Greedy **traits to add**: {sum(len(t['add']) for t in T if t['add'])} traits (published {addn['published']}, staged {addn['staged']}) over {len(T)} π-Base spaces would let π-Base's own theorems deduce all {len(A)}.")
w(f"- **B. Disagreements** (both have a value, they differ): {len(B)} cell, a staged one (integer broom, completely normal), not yet pinned in `differences.yaml`. No published row disagrees with π-Base.")
w(f"- **C. Implications π-Base lacks:** of {r['C_total']} implication theorems of ours, {r['C_skipped']['has pi-base cross-id']} already cite a π-Base theorem and {len(nopb)} mention a property with no π-Base id; the remaining {len(C)} were tested. {len(fol)} already follow from π-Base's theorems (uncited by us); **{len(nf)} do not** (one, `baire-nonempty-implies-second-category`, only fails at the empty space, a side-condition artefact). No non-empty π-Base space is a counterexample by π-Base's own values, so none is flagged as a definitional mismatch.")
w(f"- **D. Rows with no π-Base cross-id:** {len(D)} (all published, none staged). This shows only that we recorded no counterpart.")
w(f"- **E. Properties with no π-Base cross-id:** {len(E)} (all secondary; no main property lacks one).\n")

w("## A. Values we have that π-Base lacks\n")
w("*How computed.* For each row with at least one π-Base space in the snapshot, and each π-Base space of the row, and each of our properties (main or secondary) with a π-Base cross-id: our derived value (any `lean` status) is compared with `PiBase.deduce(space).values`; a cell counts when ours is true/false and π-Base has no entry (a property whose cross-id is negated, `~P…`, is compared negated). "
  "Rows with several π-Base spaces are counted per π-Base space (none of the 53 cells falls on a multi-space row). "
  "Traits to add: per π-Base space, a greedy choice among its missing values (assert the one that lets the engine deduce most of the other missing values, repeat), then pruned to an irredundant set; each result was re-checked to deduce every missing value with no contradiction.\n")
w("### By property\n")
w("| our property | π-Base property | main? | published | staged | total |")
w("|---|---|---|---|---|---|")
bp = collections.defaultdict(lambda: [0, 0])
info = {}
for a in A:
    bp[a["prop"]][0 if a["where"] == "published" else 1] += 1
    info[a["prop"]] = a
for p, (x, y) in sorted(bp.items(), key=lambda kv: -sum(kv[1])):
    a = info[p]
    note = " (our property is the negation of this π-Base one)" if c.properties[p].pibase_literal[1] is False else ""
    w(f"| {p} | {a['pb_prop']} {a['pb_prop_name']}{note} | {'yes' if a['main'] else 'no'} | {x} | {y} | {x+y} |")
w("\nThe single biggest block is `baire` (10 cells, secondary property) and `second-category` (9; π-Base's property is Meager, so the value listed is its negation).\n")
w("### By space\n")
w("Format: π-Base space (our row): π-Base property = the value π-Base would have (our value in brackets where the property is negated).\n")
for k, title in (("published", "Published rows"), ("staged", "Staged, not yet published")):
    w(f"#### {title}\n")
    g = collections.defaultdict(list)
    for a in A:
        if a["where"] == k: g[(a["pb_space"], a["pb_space_name"], a["space"])].append(a)
    for (ps, pn, sid), L in sorted(g.items()):
        cells = "; ".join(f"{a['pb_prop']} {a['pb_prop_name']} = {'true' if a['pb_expected'] else 'false'}" + ("" if a['pb_expected'] == a['ours'] else f" (ours: {a['prop']} = {'true' if a['ours'] else 'false'})") + ("" if a["main"] else " [secondary]") for a in sorted(L, key=lambda a: a["pb_prop"]))
        w(f"- {ps} {pn} (`{sid}`): {cells}")
    w("")
w("### Traits to add (greedy)\n")
w("Each line: π-Base space; number of missing values; traits to assert in π-Base (the others then follow from π-Base's theorems).\n")
for t in sorted(T, key=lambda t: (t["where"], t["pb_space"])):
    if not t["add"]: w(f"- {t['pb_space']} (`{t['space']}`): not computed ({t.get('note')})"); continue
    w(f"- [{t['where']}] {t['pb_space']} {t['pb_space_name']} (`{t['space']}`): {t['missing']} missing; add " + ", ".join(f"{n} ({q}) = {'true' if v else 'false'}" for q, n, v in t["add"]) + ("" if t["ok"] else "  (CHECK FAILED)"))
w(f"\nTotals: {len(A)} missing cells; {sum(len(t['add']) for t in T)} traits to add on {len(T)} π-Base spaces ({addn['published']} published rows' spaces, {addn['staged']} staged).\n")
w("### Hand check of three cells\n")
w("Checked against `data/sources/pi-base/traits.yaml` read directly with PyYAML (independent of the loader) and the deduction engine (`sanity.py`): "
  "(1) S000076 Sorgenfrey plane, P000064 Baire: no trait row, 15 asserted traits, 239 values deduced, none for P000064; "
  "(2) S000118 Integer broom, P000028 First countable: no trait row, 9 asserted, 223 deduced, none for P000028; "
  "(3) S000217 Left ray topology on ω₁, P000019 Countably compact: no trait row, 6 asserted, 240 deduced, none for P000019. "
  "In all three the deduction is consistent.\n")
w("Also, for context only (not a gap in π-Base): on rows with a π-Base space, π-Base has a value for a property of ours in 473 further cells where our derived row has none; all are secondary properties we have not recorded for the row (379 published, 94 staged), plus 0 main cells. They are in `results.json` under `X`.\n")

w("## B. Values where π-Base disagrees with us\n")
w("*How computed.* Same comparison as A, cells where π-Base has a value (asserted or deduced) that differs from ours.\n")
for b in B:
    w(f"- [{b['where']}] {b['pb_space']} {b['pb_space_name']} (`{b['space']}`), {b['pb_prop']} {b['pb_prop_name']}: π-Base says {'true' if b['pb_value'] else 'false'} ({'asserted' if b['pb_asserted'] else 'deduced'}), we say {'true' if b['ours'] else 'false'} (`{b['prop']}`). **Not pinned** in `data/crosswalks/content--sources/differences.yaml` (that file pins only published rows); needs a note or a correction before the row is published.")
w("\nNo published row has a π-Base disagreement, so `differences.yaml` has no π-Base cell entries to quote; its 11 cell entries concern the book, and its other entries concern slices and citations.\n")

w("## C. Implications of ours π-Base lacks\n")
w("*How computed.* Our theorems of kind `implication` with no `cross_ids.pi-base`. Each is translated through the properties' π-Base cross-ids (negated ids flipped) to the forbidden conjunction (hypotheses and negated conclusion). "
  "`PiBase.refute` (propagation) says whether π-Base's theorems rule it out; for completeness I also ran a SAT check (pysat, π-Base's 948 theorems as clauses over 251 variables) with the conjunction as assumptions: for all 31 tests the two agree. "
  "For those not refuted, every π-Base space whose values (asserted or deduced) satisfy the whole forbidden conjunction is listed (this would be a definitional mismatch or an error).\n")
w("### Not following from π-Base's theorems\n")
for x in sorted(nf, key=lambda x: x["id"]):
    hyp = " & ".join(("" if v else "~") + pb.properties[q].name for q, v in x["pb_lits"].items() if v == (True)) 
    forb = " & ".join(("" if v else "not ") + pb.properties[q].name + f" ({q})" for q, v in x["pb_lits"].items())
    stm = f"{' & '.join(h for h,_ in [(p,v) for p,v in x['hyp']])} => {x['concl'][0] if x['concl'] else 'false'}" if x["concl"] and x["concl"][1] else f"{' & '.join(p for p,_ in x['hyp'])} => {'~' + x['concl'][0] if x['concl'] else 'false'}"
    cond = f" Side condition: {', '.join(cc for _, cc in x['conditions'])} (the theorem holds only for nonempty spaces)." if x["conditions"] else ""
    ce = x.get("counterexamples")
    cex = f" Counterexamples by π-Base's values: {', '.join(s + ' ' + pb.spaces[s].name for s in ce)} (the empty space, excluded by the side condition)." if ce else " No π-Base space is a counterexample."
    w(f"- `{x['id']}`: {stm}. In π-Base terms the forbidden combination is {forb}.{cond}{cex}")
w("\nCaution: π-Base's definitions may bundle separation axioms or nonemptiness differently from ours, and the cross-ids map by concept, so each of these needs checking against π-Base's definition before being called a missing theorem.\n")
w("### Already follow from π-Base's theorems (uncited by us)\n")
w(f"{len(fol)} implications: " + ", ".join(f"`{x['id']}`" for x in sorted(fol, key=lambda x: x['id'])) + ".\n")
w("### Not tested (a property of the theorem has no π-Base id)\n")
w(f"{len(nopb)} implications: " + ", ".join(f"`{i}` (no id: {', '.join(m)})" for i, m in sorted(nopb)) + ".\n")
w(f"All {r['C_total']} implications are published theorems; none comes from the staged theory without a π-Base citation.\n")

w("## D. Rows with no π-Base cross-id\n")
w("*How computed.* Rows (published or staged, family members included) whose `cross_ids.pi-base` is empty or names no space in the snapshot. This shows only that **we recorded no counterpart**; π-Base may well contain these spaces under a different description, and we have not searched it beyond what the notes record.\n")
for d in sorted(D, key=lambda d: d["space"]):
    w(f"- `{d['space']}`: {d['name']}" + (f" (construction: `{d['construction']}`)" if d["construction"] else ""))
w("\nExplicit statements in the repository that a row has no π-Base counterpart: the notes for the comb space (`notes/connectedness-study/parcels/comb.md`) say π-Base has \"no entry found by a search for 'comb'\" (a search of the title only; I did not repeat it beyond scanning π-Base names and aliases for the keywords of these rows, which found no space named for the comb, Vaughan, Franklin–Rajagopalan or the cone over the lexicographic square). "
  "The grid-completion plan (`notes/grid-completion/spaces.csv`) notes that π-Base's S000215 \"Mysior plane\" is \"not our Mysior's space (different paper)\". "
  "Nothing else was found. π-Base does have names suggesting relatives of some rows (the rational sequence topology S000057, the left ray topology S000217, ordinal spaces), but a relative is not the same space; I did not compare them.\n")

w("## E. Properties with no π-Base cross-id\n")
w("*How computed.* Properties of `content/` (main and secondary, staged theory included) whose `cross_ids.pi-base` is absent.\n")
w("Main: none.\n")
w("Secondary: " + "; ".join(f"`{e['id']}` ({e['name']})" for e in E) + ". I did not search π-Base for equivalents.\n")
w("## Limits\n")
w("- Deduction in π-Base and `refute` are propagation-based like upstream's engine; the SAT cross-check in C agrees on all 31 implications.\n- The snapshot is of 2026-11-28; upstream may have added traits or theorems since.\n- Bundling differences (e.g. what π-Base's Baire, regular or countably paracompact assume) are handled only by the properties' cross-ids as recorded by the crosswalk; a mismatch there would show up as a B or C item.\n- Only the staged rows' status at the time of the archive is reflected; another agent is moving files into `content/`.\n")
open("../report.md", "w").write("\n".join(out))
