# Reducing the witnesses of the 32-property finite T₀ study

Every one of the 2,260 allowed rows of the [32-property study](full-property-extension.md) has a
witness, a finite poset realising the row. Many are large (up to 6,786 points), which makes them
expensive or impossible to certify in Lean: the worst are XB (792 points) and XC (856 points),
whose fixed-point property rests on single SAT runs of 2.5 and 3.3 hours
([hard rows](hard-rows.md)), homology cores with many chains, and large decorations. This note
records a multi-target test-case reducer for the witnesses, `tools/finite_t0_reduce.py`, designed
by the owner, and its first results. Nothing here is certified in Lean; every value is either a
stored value of the study, carried by a stated rule, or computed by the checks below.

## Method

**Targets and spray.** Every allowed row is a target with a current best witness. Any evaluated
candidate that is established to realise some row and is smaller than that row's best replaces it,
whichever row was being reduced when it was generated ("spray"; logged as such). Rows are reduced
from the smallest current witness to the largest, one row per worker process (`--jobs N`), and a
worker sees the best table as it was when it started.

**Order.** Candidates are compared shortlex on (points, strictly comparable pairs, canonical
encoding), the encoding being the sorted covering pairs after canonical relabelling. The
canonical form (no graph-isomorphism library is available in the environment) is colour
refinement on the cover graph, started from depth and height, followed by
individualisation-refinement with automorphism pruning and a node budget; every canonical labelling
is a linear extension. On the posets of at most five points it is a complete invariant (test). When
the budget runs out the least encoding found is used and marked inexact: equal encodings still mean
isomorphic posets, so this can only cost cache hits. Candidates are cached by canonical form, so
moves that only relabel are never progress; moves that change the poset at equal counts and lower
the encoding are.

**Passes**, run in this order and repeated until none makes progress: delete blocks of points
(halving block sizes, delta-debugging style), then single points; delete beat points; delete weak
points; contract a covering pair; delete a covering pair; chain-to-V (a ⋖ b ⋖ c becomes a ⋖ b,
a ⋖ c); move the lower end of a covering pair to another point of the same depth (posets of at most
150 points, at most 2,000 moves a call; kept only at equal or smaller counts); for disconnected
witnesses, swap a component for a smaller connected established space with the same component
profile (Euler characteristic, torsion-free homology, trivial H₁, aspherical, the three π₁
properties other than simple connectivity, contractible). After every accepted candidate its beat
core is evaluated as a candidate in its own right. Every pass is run whether or not it is known to
be sound: soundness is decided only by whether the candidate's coordinates can be established.

**Preservation.** A move declares the coordinates it preserves; their values are carried from the
parent with the move and the parent's digest as provenance, and are never recomputed.

| Move | Carried coordinates |
|---|---|
| Beat-point deletion; the beat core | the weak-homotopy-invariant coordinates (empty, connected, the four π₁ properties, asphericity, the four homology coordinates, χ = 0), the H-space coordinate and the fixed-point property |
| Weak-point deletion | the weak-homotopy-invariant coordinates; the H-space coordinate and the fixed-point property are recomputed |
| Component swap with the same component profile | the weak-homotopy-invariant coordinates and the H-space coordinate; the symmetry and order coordinates and the fixed-point property are recomputed |
| Relabelling (an isomorphic poset) | everything (a cache hit) |
| Recipe: drop a decoration operator, or thin one (fewer twin copies, fewer points above the twins, a shorter beat extension), when every enclosing operator is a disjoint union, suspension, product or opposite order | as for beat-point deletion |
| Every other move (including recipe moves inside a wedge or another decoration, dropped summands, hoisted subterms and swapped pieces) | nothing |

A single-point deletion is classified by what it is: deleting a beat point is a beat-point deletion
and deleting a weak point (a point whose strict lower or strict upper set is contractible) is a
weak-point deletion. The beat-point facts are the study's (Stong; the fixed-point property passes
both ways, Lean `orderFixedPointProperty_erase_iff`); the weak-point fact is Barmak and Minian's.
The H-space coordinate (some component has a one-point beat core) is a homotopy invariant but not a
weak-homotopy invariant, so weak-point deletion does not carry it.

**Recipe moves.** A witness that came from a structured construction term (`finite_poset_constructions.build`) keeps its term, provided the term rebuilds the same poset (checked by canonical form). Of the 2,260 initial bests, 515 do. On those witnesses the recipe moves run before the flat passes; the flat passes still run afterwards. A recipe move edits the term and rebuilds the poset, and the result is evaluated as an ordinary candidate, with the same tiers, pruning, spray and pending pool. The moves, coarse to fine:

* drop a decoration operator (add-beat-points, add-maximal-points, semiregularise, beat-extension);
* drop a summand of a wedge, disjoint union or product;
* replace a subterm by one of its own subterms;
* thin a decoration: fewer copies, fewer points above the twins, or one step fewer of a beat extension;
* replace the 14-point circle by the 4-point circle or the 11-point circle of `finite_t0_fpp_models.CIRCLE_ELEVEN_COVERS`.

An accepted candidate keeps its new term.

The decoration operators add beat points: this is the "beat-points" transfer rule of `finite_poset_constructions.homotopy`. Removing them is therefore a homotopy equivalence (Stong). Disjoint union, non-Hausdorff suspension, product and the opposite order all take homotopy equivalences of finite spaces to homotopy equivalences. So in such a context the beat-point carry applies. Under a wedge, the base point may move, so nothing is carried there. A swapped piece is a different, only weakly equivalent model, so everything is recomputed.

XB and XC (and the M3 and R witnesses) are stored only as cover lists. Their graph-of-spaces constructions in `finite_t0_hard_rows` (`xb`, `xc`) already use the smallest parameters the builders allow:

* the crowns are 4-point circles;
* the torus edges are C₄ × C₄, or C₈ × C₄ where a degree-2 map forces it;
* the vertex pieces are K × C₄, with K the presentation complex of Higman's group.

No smaller model of K is established in the repository, so recipe moves have nothing to shrink there. Those witnesses get only the flat passes.

**Checks, in three tiers, pruned.** After every step the reducer keeps the rows that are consistent
with the values established so far and whose best is larger than the candidate, and stops as soon
as none is left; later steps are not run.

The steps run cheapest first, so that most rejections stop early:

* Tier 1, in order: the seventeen order coordinates; χ (a signed chain count), where χ ≠ 1 already
  rules out rational acyclicity, since χ is the alternating sum of the rational Betti numbers; the
  H-space coordinate (beat cores of the components); core isomorphism (below); Betti numbers over
  𝔽₂ of the order complex of each component's weak core (bit-packed elimination); integral homology
  of the weak core (the sparse elimination of `finite_t0_acyclic_rows.reduced_homology`, memoised by
  the weak core's canonical form), with H₁ ≠ 0 giving "not simply connected" and a free part of H₁
  giving "infinite π₁"; the automorphism coordinates, here only on posets of at most 120 points.
* Tier 2: π₁ of each component from the edge-path presentation of its weak core
  (`finite_t0_pi1_certificates.edge_pres`), simplified by Tietze eliminations, matched against the
  library of certified targets (`targets()`, trying up to five spanning-tree roots), and otherwise
  analysed by the automations below.
* Then, still in tier 1, the automorphism coordinates (5 s), the cheap fixed-point rules
  (disconnected; a fixed-point-free automorphism; rationally acyclic, by the finite-poset Lefschetz
  theorem) and a 2-second SAT run for a fixed-point-free map; then, in tier 2, the automorphism
  coordinates again (60 s), a 20-second SAT run, and the propagation search of
  `finite_t0_certificates` (cores of at most 200 points, 3,000 nodes).

The 𝔽₂ step only rejects soundly, by universal coefficients (bᵢ(𝔽₂) = bᵢ + tᵢ(2) + tᵢ₋₁(2), with
tᵢ(2) the number of 2-primary cyclic summands of Hᵢ). If b₁(𝔽₂) > 0, then H₁ ≠ 0. If some bᵢ(𝔽₂) > 0
with i ≥ 1, the space is not acyclic. If every bᵢ(𝔽₂) with i ≥ 1 is 0, every rational Betti number
is 0. It never concludes torsion-freeness or H₁ = 0, which mod-p ranks cannot establish.

**Cost of a rejection.** On XB (792 points), 60 candidates were drawn from block deletion, point
deletion, cover contraction, cover deletion and chain-to-V, and evaluated against the initial best
table. Before these changes the median cost was 2.1 s (10th percentile 1.6 s, 90th 3.8 s); 59 of the
60 were rejected only at integral homology. After them the median is 1.5 s (10th percentile 0.9 s,
90th 2.0 s). The median step times are: canonical form 20 ms; order coordinates 5 ms; χ 1 ms; core
isomorphism 77 ms; 𝔽₂ Betti numbers 0.2 s; integral homology 1.2 s, on an order complex of 31,533
simplices over a 729-point weak core.

The 𝔽₂ step settles only 3 of the 60, and that is the limit. Every row still alive for these
candidates has torsion in its homology, while the candidates have torsion-free homology (ℤ, 0, ℤ,
ℤ). Ranks modulo finitely many primes cannot prove a group torsion-free, so a sound rejection
needs the integral computation. Making rejections cost tens of milliseconds here would need a
faster integral method, such as a discrete-Morse reduction of the order complex before elimination;
that was not attempted.
* Tier 3: a candidate that still has an unknown coordinate is put in the pending pool and never
  accepted.

The SAT test is `finite_t0_fpp_models.fast_fixed_point_free_map` on the beat core, run in a forked
child that is killed at the time limit (below). A timeout is "unknown", never the fixed-point
property.

**Core isomorphism.** The beat core and the weak core of every established space (the three smallest
stored witnesses of each row, and every accepted witness) are indexed by canonical digest. A
candidate (or a component) whose beat core matches carries the homotopy coordinates, the H-space
coordinate and the fixed-point property of the indexed space; one whose weak core matches carries
the weak-homotopy-invariant coordinates. Weak cores are not unique, so this is best effort.

**The upper bound (an addition to the owner's design).** Every finite T₀ space realises one of the
2,260 allowed rows (`ncard_realisedRows_le`, Lean). So when every allowed row consistent with the
values established so far agrees on a coordinate, that value is established, with evidence
`upper-bound`. It is on by default and can be turned off (`--no-theory`); the evidence records every
use. A candidate consistent with no allowed row would be a contradiction and is never accepted (none
has occurred).

**Automations.** Each settles one direction of a coordinate (`analyse_group`, `Evaluator.profile_pi1`).

| Check | Settles | Basis |
|---|---|---|
| Bounded Todd–Coxeter (3,000 cosets) | finite of order N; trivial iff N = 1; abelian or not from the regular representation; finite nontrivial gives torsion, hence not aspherical | coset enumeration; Hatcher Prop. 2.45 |
| Abelianisation (Smith form) | free rank > 0: infinite and nontrivial; torsion: nontrivial | a map onto ℤ |
| Free-product decomposition of the simplified presentation | two or more nontrivial factors: infinite and nonabelian; torsion-free iff every factor is | Lyndon–Schupp IV.1.6 (not checked against the source) |
| One generator | the cyclic group ℤ/m | |
| One relator | torsion-free iff the relator is not a proper power | Karrass–Magnus–Solitar (Lyndon–Schupp IV.5.2, not checked against the source) |
| A proper-power relator uᵏ with u nontrivial in the abelianisation or in a permutation representation | an element of finite order: not torsion-free, not aspherical | Hatcher Prop. 2.45 |
| Permutation representations into S₃, S₄, S₅ (bounded search) | a nonabelian image: nonabelian | |
| Bounded Knuth–Bendix (`finite_t0_group_certificates.KnuthBendix`, 300 rules) | commutators rewriting to 1: abelian (rules are consequences even when completion stops); with a confluent system also trivial, nonabelian, torsion and finite | |
| Simply connected | abelian, finite, torsion-free; aspherical iff acyclic | Hurewicz and Whitehead |
| Core height ≤ 1 (beat or weak core) | π₁ free of rank 1 − χ; aspherical | the order complex is a graph |
| Free π₁ (no relator left) and nonzero homology in degree ≥ 2 | not aspherical | a K(F, 1) is a wedge of circles |
| 2-dimensional weak core, Tietze with no relator dropped and none left | aspherical | the presentation complex collapses to a graph |
| 2-dimensional weak core, Tietze with a relator dropped | not aspherical | the complex is the simplified presentation complex wedge a 2-sphere |
| 2-dimensional weak core, Tietze leaves one relator, not a proper power, none dropped | aspherical | Lyndon's identity theorem (Lyndon–Schupp III.11, not checked against the source) |
| Core isomorphic, by canonical form, to an established space | carried values | above |

The 2-dimensional rules use the order complex of the weak core: when it has dimension at most two,
collapsing the spanning tree identifies it, up to homotopy, with the presentation complex of the
edge-path presentation. A Tietze elimination (a generator occurring once in a relator) is a homotopy
equivalence of presentation complexes, and deleting a relator that has become freely trivial, or a
duplicate of another up to cyclic permutation and inversion, removes a wedge summand S². So the
order complex is the final presentation complex wedge d spheres, d the number of deleted relators;
the tool checks on examples that 1 − (generators) + (relators) + d is the Euler characteristic.
These are short paper arguments from standard facts; they have not been checked against a source.

Each automation is tested on known spaces (`tests/test_finite_t0_reduce.py`): the four-point circle,
the torus (as C₄ × C₄ and as a presentation complex), the projective plane, the Klein bottle, S², S³,
the binary icosahedral complex, the S₃ complex, P(2I) ∨ P(2I) and the Higman complex, plus group
presentations (ℤ/5, S₃, A₄, the quaternion group, the binary icosahedral group, ℤ², ℤ/2 ∗ ℤ/3,
ℤ² ∗ ℤ, ℤ/2 × ℤ/2, ℤ/2 × ℤ, BS(1, 2)). All give the expected answers; the Higman complex's
asphericity is (correctly) left unknown, being a literature claim.

**Pending pool.** For each row the five smallest candidates whose established coordinates all match
the row but which have an unknown coordinate are kept in `reduction-pending.json`, with the
established values and their evidence, the unknown coordinates and what each check returned. They
never replace a best witness and the reducer does not shrink from them.

**Timeouts.** CaDiCaL cannot be interrupted from Python (`interrupt` raises `NotImplementedError` in
the timer thread), so `sat_fixed_point_free_map(..., seconds=...)` used to ignore its limit. The fix
in `finite_poset_constructions.py` (written by another worker, reviewed here and kept) runs the search
in a forked child killed at the limit: on XB a 5-second limit stops at 5.0 s; small cases still
answer correctly; an exception in the child becomes a `RuntimeError`; an interrupt kills the child.
The tests of that tool pass, and a test of the time limit was added here.
`finite_t0_fpp_models.fast_fixed_point_free_map` has the same ignored timer; the reducer calls it
through the same forked-child wrapper rather than with its `seconds` argument.

## Results

These are interim figures from 2026-12-11, taken after the first round had finished 1,140 of the
2,260 rows, the smallest first (up to about 60 points). The run continues in the background and is
resumable. The figures include six XB/XC rows from an earlier XB/XC-first stage, since dropped; none
of those rows improved.

| | Before | Now |
|---|---|---|
| Total points over the 2,260 rows | 431,197 | 417,240 |
| Largest witness | 6,786 | 6,786 |
| Witnesses with 0–50 points | 1,010 | 1,176 |
| Witnesses with 51–100 points | 365 | 247 |
| Witnesses with 101–200 points | 471 | 426 |
| Witnesses with 201–500 points | 297 | 294 |
| Witnesses with more than 500 points | 117 | 117 |

* 779 rows have a smaller witness (725 of them with fewer points); 1,434 replacements were spray.
* Candidates: 529,206 pruned, 10,221 realising some row, 31 pending; no contradiction between a
  carried or stored value and a computed one.
* The study's own evaluator (with a 60-second SAT search) re-checked the 700 reduced witnesses of at
  most 40 points and found no disagreement; the 242 coordinates it could not decide are π₁
  properties.
* XB and XC (12 rows, 792–1,665 points) are unchanged so far. The six reduced in the dropped stage
  saw about 300 candidates each, all pruned. The run reaches them last.
* Tier 2: Todd–Coxeter fired 2,409 times and settled a coordinate 332 times; Knuth–Bendix 489/482;
  permutation representations 2,077/1,594; the one-relator rule (Lyndon) 1,235/1,235; the target
  library matched 38,398 of 48,469 π₁ computations.
* Recipe moves: 457 tried, 33 accepted (16 of them piece swaps).
* Pending: 19 candidates for 11 rows (10 still smaller than the best). Unknown coordinates: finite π₁
  (9), torsion-free π₁ (8), aspherical (6), simply connected (1), abelian π₁ (1).

`uv run tools/finite_t0_reduce.py table` prints the current figures.

## Reproduce

```sh
W=work/finite-poset-study
uv run tools/finite_t0_reduce.py prepare                      # collect the stored witnesses (100 s)
uv run tools/finite_t0_reduce.py run --jobs 10 --rounds 5     # all rows, smallest first; resumable
uv run tools/finite_t0_reduce.py table [--chains]
uv run pytest tests/test_finite_t0_reduce.py tests/test_finite_poset_constructions.py -n 0
```

The state (`$W/reduced-witnesses.json`, `$W/reduction-pending.json`, `$W/RED-progress.json`,
`$W/RED-index.json`) is written atomically; rerunning `run` resumes the current pass. The event log
is `$W/RED-log.jsonl`; the notebook `$W/RED-notebook.md`. `reduced-witnesses.json` has a
`witnesses` list in the format `full32_collect.py` reads.

---

This note was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
