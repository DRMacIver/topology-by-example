# Random finite T₀ spaces against the reduced witnesses

The [witness reducer](witness-reduction.md) shrinks the 2,260 witnesses of the 32-property study by
local moves. This note tests the owner's hunch that large witness sizes are not intrinsic, and that
spaces realising interesting rows are denser at mid sizes (about 15–150 points) than the hand
constructions suggest. The method is random generation plus the reducer's own automated evaluation.
Nothing here is certified in Lean. Every value is computed by the reducer's `Evaluator`, carried
by its stated rules, or settled by the small-cancellation rule described below.

## Method

`tools/finite_t0_random.py` draws random finite posets from five seeded generators.

* `graded`: graded posets with 2–6 layers of random width and a cover probability between
  consecutive layers, optionally with skip relations; 80% are made connected.
* `lm`: face posets of Linial–Meshulam complexes, sometimes with the order reversed. The
  complexes have 5–11 vertices, a complete or random 1-skeleton, and each available triangle is
  added with probability p = n^−α, α ∈ [0.3, 1.1]. The regimes reported in the literature are
  asymptotic: π₁ is hyperbolic for p ≪ n^−1/2 and trivial above about (3 log n / n)^1/2
  (Babson–Hoffman–Kahle). It is torsion-free with cohomological dimension ≤ 2 below n^−3/5, and has
  2-torsion between n^−3/5 and n^−1/2 (Costa–Farber). These were read from abstracts and secondary
  sources only (not checked against the sources); at n ≤ 11 they serve only to spread p.
* `surface`: random triangulated surfaces with random edits.
  * Each surface is a connected sum of up to three tetrahedron boundaries, six-vertex projective
    planes and seven-vertex tori.
  * It is then randomised by stellar subdivisions and 2–2 flips.
  * Then up to three triangles are removed and up to four random triangles added.
* `presentation`: presentations with 2–3 generators and 1–3 cyclically reduced relators of length
  3–12. Each is turned into a finite space by `finite_poset_constructions.presentation_complex`.
* `combo`: two small pieces combined by one operation, then up to three decorations.
  * The pieces are crowns, S⁰, the point, S², S³, the 4-, 11- and 14-point circles, RP², the
    Moore space M(ℤ/3, 1), or small cores drawn from the other generators.
  * The operation is a product, a wedge, a join (ordinal sum), a non-Hausdorff suspension or a
    disjoint union.
  * The decorations are beat points, maximal points, semiregularisation and the opposite order.

The beat core of each sample is evaluated. The weak core is evaluated too when it is smaller, and
the raw sample half of the time. Evaluation uses the reducer's `Evaluator` against its current
best table. That table is read-only from `reduced-witnesses.json`, merged with our own hits and
reloaded every 5 minutes. Pruning stops evaluation as soon as no consistent row has a larger best,
so a candidate reaches "realises" only when it beats a best witness (shortlex on points, relations
and encoding).

A further 3% of samples are evaluated with no pruning at all, which shows which row a random space
realises and how its size compares with that row's best. Improvements are checked by
`finite_t0_random.py verify`, which re-evaluates them with the study's own evaluator
(`finite_poset_search.evaluate` plus a 60-second SAT search for a fixed-point-free map).

## Small-cancellation rules (added to the reducer)

`finite_t0_reduce.py` gains a tier-2 step `small-cancellation`, run after `pi1`. The change is
additive: a new step, a stored presentation on the component profile, and the functions
`small_cancellation`, `sc_group_facts`, `condition_t` and `min_pieces`.

**Definitions** follow Lyndon–Schupp, Chapter V (not checked against the source).

* R is the symmetrised set of relators.
* A piece is a common prefix of two distinct elements of R.
* C(p) means no element of R is a product of fewer than p pieces.
* The implemented T(q) is stronger than the book's, which is the safe direction. No r₁, …, r_h
  in R (3 ≤ h < q) may have every cyclically successive product cancelling while r_{i+1} ≠ r_i⁻¹
  for i < h. Unlike the book, r₁ is not required to differ from r_h⁻¹, so more tuples are tested.
* The longest piece prefix of each element is its longest common prefix with a neighbour in
  sorted order.

**Hypotheses.** The rule applies to the Tietze-simplified edge-path presentation. It needs at least
one relator, with every relator nonempty, cyclically reduced and not a proper power, and no two
relators equal up to cyclic permutation and inversion. The presentation must then satisfy C(6),
C(4)–T(4) or C(3)–T(6). C′(1/6) and C′(1/4)–T(4) are reported but imply these. Up to five
spanning-tree roots are tried, because the simplified edge-path presentation depends on the tree.
Under these hypotheses the presentation complex P is aspherical (Huebschmann 1979, Theorem 4, as
cited in arXiv:2112.01912; not checked against the source).

**Conclusions about π₁.** P is a 2-dimensional K(G, 1), which gives four conclusions. They need no
identification of the space with P.

* G is torsion-free (Hatcher Prop. 2.45).
* χ(P) = 1 − g + r ≠ 1 gives G nontrivial, since a contractible P has χ = 1.
* A nontrivial torsion-free G is infinite.
* An abelian group with a 2-dimensional K(G, 1) is 1, ℤ or ℤ². So χ(P) < 0, or an abelianisation
  with torsion or of rank > 2, gives G nonabelian.

**Asphericity of the space** is concluded only on the 2-skeleton route, the same argument as the
reducer's Lyndon rule. It needs two things:

* the weak core has height at most 2, so its order complex K has dimension at most 2; and
* Tietze dropped no relator for the root used.

Collapsing the spanning tree identifies K up to homotopy with the presentation complex of the
edge-path presentation. Each Tietze elimination is a homotopy equivalence of presentation
complexes. So K ≃ P, and K is aspherical.

**Tests** (`tests/test_finite_t0_random.py`):

* Surfaces of genus 2 and 3 are C′(1/6).
* The torus is C(4)–T(4) and not T(6).
* RP² (a proper power), S₃ and a repeated relator are rejected.
* The facts for genus 2, the torus (abelian ℤ², not marked nonabelian) and the Klein bottle
  (nonabelian, from H₁ = ℤ ⊕ ℤ/2) are as expected.
* On random 2–3-generator presentations satisfying a condition, no conclusion contradicts Todd–Coxeter,
  Knuth–Bendix, the permutation representations or the abelianisation (400 in the test; 471 of
  3,000 in an offline scan, with no contradiction).
* The step proves a known two-relator presentation complex aspherical, and leaves RP² not
  aspherical.

**Firing.**

* In sampling it fired 1,455 times and settled a coordinate 253 times.
* On the reducer's pending pool (`scan-pending`, read-only), 61 component presentations satisfied
  C(4)–T(4). That settled an unknown coordinate for 58 of the 418 distinct candidates: torsion-free
  π₁ 58 times, aspherical 40 times.
* The running reducer loaded the old module, so it uses the rule only after a restart.

A limitation: random 2-relator C(6) presentations rarely stay small-cancellation after passing
through a finite model and the edge-path presentation. The Tietze words come out long and
overlapping. A rule applied to the source presentation would fire far more often, but it would
need the recipe; it was not attempted.

## Results (interim: 12:06 on 2026-12-11, about 2 hours of sampling)

Sampling ran on 4 cores for the first hour, then on 3. In that time 28,231 samples were drawn, with
no errors.

**The mix.** The first hour used a uniform mix. Graded and LM samples gave no improvements, and
graded ones cost 4.9 s each. Presentation and combo samples gave 35 of the 41 improvements. From
sample 9,890 the mix was changed to graded 0.3, lm 0.3, surface 1, presentation 3 and combo 3
(recorded in the mix history in `RAND-stats.json`).

| Generator | Samples | Improvements | s/sample |
|---|---|---|---|
| combo | 9,185 | 35 | 0.56 |
| presentation | 9,244 | 27 | 0.51 |
| surface | 4,398 | 7 | 0.10 |
| graded | 2,659 | 1 | 4.93 |
| lm | 2,745 | 0 | 0.09 |

**Improvements.**

* 43 rows got a smaller witness than the reducer's best at the time it was found; 37 of them
  with fewer points, saving 950 points.
* 33 are still smaller than the reducer's current best.
* A long SAT run on one pending sample added a 44th row: a 95-point FPP space for row
  `00000011001001000001100100100000`, against the reducer's 196 (`RAND-resolved.json`).
* By row class (a row can be in several): nonabelian π₁ 27, aspherical 19, FPP 16,
  torsion in homology 12, torsion in π₁ 10, rigid 10, disconnected 9.
* Old sizes ranged from 9 to 227 points (seven in 101–200, one over 200). New sizes are 9–104.
* The study evaluator re-checked the 34 best improvements of at most 200 points and found no
  disagreement. The 57 coordinates it could not decide are π₁ coordinates or asphericity.

The most striking improvements (reducer's best when found → new size):

* 227 → 60: connected; π₁ nonabelian, infinite, torsion-free; aspherical; torsion in H; χ = 0;
  FPP; rigid; semiregular. This came from a surface with edits. The reducer has since reached 41.
* 136 → 37 (combo), 131 → 35 (presentation), 134 → 43 (presentation): connected; aspherical
  with nonabelian, infinite, torsion-free π₁; torsion in H; χ ≠ 0; FPP. For example, the
  presentation complex of ⟨a, b, c | b⁻²a²c⁻²⟩ has a 35-point beat core with the fixed-point
  property.
* 101 → 29 (combo): aspherical, nonabelian torsion-free π₁, χ = 0, no FPP, rigid.
* 114 → 54 (surface): aspherical, nonabelian π₁, torsion in H, χ = 0, semiregular.
* 83 → 37 (combo), 101 → 57, 94 → 53, 99 → 61 (presentations): nonabelian infinite π₁ with
  torsion; not aspherical; H torsion-free; χ ≠ 0. The last three have FPP.

**Density.** In the unpruned evaluations, almost every sample realises a decided row. The ratio of
sample size to that row's best has these medians:

| Generator | Median ratio | Samples at or below the best |
|---|---|---|
| combo | 1.5 | 54 of 268 |
| graded | 1.67 | 26 of 69 |
| lm | 2.9 | 3 of 71 |
| presentation | 3.5 | 12 of 244 |
| surface | 3.8 | 9 of 114 |

**Evidence on the hunch.** It is supported for one region of the table: connected spaces with
non-trivial π₁ that are aspherical or have FPP. There, random presentation complexes and small
combinations improve witnesses by factors of 2 to 4. That region includes the FPP aspherical rows
with torsion in homology. These are the rows XB and XC belong to, although XB's and XC's own rows
(792–1,665 points) have not been hit.

Disconnected rows and rows needing simply connected spaces improved only slightly, by 2 to 20
points. Graded and Linial–Meshulam samples realise rows readily, but rarely beat the reducer.

## The pending pool (work queue)

`RAND-pending.json` holds 24 rows, smallest examples first. Groups by unknown coordinate:

| Unknown coordinates | Entries (rows) | Smallest example vs reducer best |
|---|---|---|
| aspherical, torsion-free π₁ | 29 (10) | 48 vs 100 |
| all four π₁ coordinates and aspherical | 27 (7) | 85 vs 149 |
| aspherical, finite π₁, torsion-free π₁ | 16 (4) | 57 vs 124 |
| abelian π₁, aspherical, torsion-free π₁ | 11 (3) | 48 vs 87 |
| fixed-point property | 9 (2) | 95 vs 196 (now resolved) |
| abelian, finite and torsion-free π₁; aspherical | 4 (2) | 65 vs 125 |
| aspherical | 2 (1) | 29 vs 101 |
| abelian π₁ | 1 (1) | 44 vs 101 |

The smallest example of each group comes from a presentation sample, except the FPP group (a
surface) and the aspherical-only group (a combo). `resolve-pending` (120 s SAT, 30 s group
analysis) settled one FPP entry. The rest still need π₁ arguments (`RAND-resolved.json`
`still_pending`).

## Merging (not done)

The reducer has no entry point that adopts outside witnesses. `prepare` rebuilds the whole state
from scratch, and `RAND-hits.json` is deliberately not in the `witnesses` format it collects.

A safe manual merge mirrors the reducer's `merge()` and needs the reducer stopped. For each row of
`RAND-hits.json` `improvements` (and `RAND-resolved.json`):

1. replace `best[row]` when `record_key` is smaller, keeping `initial`; and
2. add the core digests to `RED-index.json`.

## Reproduce

```sh
W=work/finite-poset-study
uv run tools/finite_t0_random.py sample --jobs 3 --hours 3 [--mix graded=0.3,lm=0.3,surface=1,presentation=3,combo=3 --note "..."]
uv run tools/finite_t0_random.py report [--top 10]
uv run tools/finite_t0_random.py verify [--max-n 200]
uv run tools/finite_t0_random.py resolve-pending [--sat 120 --minutes 15]
uv run tools/finite_t0_random.py scan-pending
uv run pytest tests/test_finite_t0_random.py tests/test_finite_t0_reduce.py -n 3
```

* State files: `$W/RAND-hits.json`, `$W/RAND-pending.json`, `$W/RAND-stats.json` (counts, mix history,
  next index) and `$W/RAND-resolved.json`, all written atomically.
* Logs: `$W/RAND-log.jsonl`, `$W/RAND-run.log`.
* `sample` resumes from the stored index and keeps the last mix unless `--mix` is given. SIGTERM
  or SIGINT to the Python main process stops it cleanly.

---

This note was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
