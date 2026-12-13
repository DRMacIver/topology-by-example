# Resolving witness neighbours

The 11 December 2026 handoff resumed from `f7f1b3a9`, seven commits beyond the
then-published head of [PR #356][pr]. The reducer's witness table had one
computational witness for each of the 2,260 allowed rows. The search uses a
copy of that table and the reducer and sampler checkpoints. Partial generated
Lean witness files and the fixed-point replacement experiment are still in the
original working copy.

## First pass

The neighbourhood driver tries local changes to the current witnesses in
increasing order of size. It evaluates all 32 coordinates without pruning by
the size of the best known witness. For an undecided candidate, it tries
smaller posets that preserve the undecided coordinates, component count, Euler
characteristic and component homology. It then tries to shorten the component
presentations while preserving their undecided coordinates and abelianisation.
The pass used at most 30 distinct neighbours per witness and budgets of 15
poset evaluations and 25 presentation evaluations per undecided candidate.

| Parent sizes | Witnesses | Distinct neighbours evaluated | Rows resolved | Undecided |
| --- | ---: | ---: | ---: | ---: |
| 0–22 | 738 | 13,869 | 13,869 | 0 |
| 0–44, cumulative | 1,196 | 26,937 | 26,935 | 2 |
| 0–65, cumulative | 1,371 | 32,087 | 32,085 | 2 |

The two undecided neighbours had 27 and 33 points. Poset reduction took them
to 22 and 18 points respectively, with asphericity the sole undecided
coordinate in both cases. Their nontrivial weak cores had 21 and 11 points.
Their order complexes had dimension three, so the original evaluator could
compute the fundamental group from the 2-skeleton while leaving asphericity
undecided.

## Elementary simplicial collapses

Whenever a simplex has exactly one immediate coface, it is a free face. A
larger coface would contain at least two immediate cofaces of the simplex.
Removing the free face and its sole coface is an elementary simplicial
collapse and preserves the homotopy type. The evaluator tries these collapses
while keeping all vertices, with a cap of 20,000 chains in the weak core.
If the remaining complex is a graph, its fundamental group is free of rank
$1-\chi$ for a connected component, and it is aspherical. [Barmak and Minian,
*Simple homotopy types and finite spaces*][collapse]

The complexes on 21 and 11 vertices collapsed to graphs with 35 and 14
edges, respectively. Re-evaluation with an empty witness index resolved both
original neighbours and both reduced cases. Three candidates in the earlier
reducer pending pool also reached complete rows when the check fired.
All seven rows already had smaller witnesses. The gain in this pass was a
new way to decide their properties.

## Witness improvements

Adoption re-evaluated and accepted 71 neighbourhood records and three
recovered sampler candidates. Across both sources, 59 rows gained a smaller
number of points. The neighbourhood pass alone reduced 17 aspherical,
torsion-free rows by point count.

* **101 to 29 points** for row `00000011000001000000100100100101`. The
  candidate uses the weak homotopy type of a product of a figure eight with
  a circle. Its fundamental group is infinite, nonabelian and torsion-free.
* **196 to 95 points** for row `00000011001001000001100100100000`. The
  95-point space is rigid, semiregular, connected and aspherical, has
  torsion-free fundamental group, and has the fixed-point property. Its
  first homology and Euler characteristic are both nonzero. These are the
  two coordinates that differ from the 1,661-point XC row
  `00000011001001000001100100100011`.

The XB and XC witness sizes stayed between 792 and 1,665 points.

## Cover contractions

A targeted follow-up reduced the 29-point witness further. Identifying the
endpoints of one cover gave a 28-point candidate whose only undecided
coordinate was asphericity. Every inverse principal lower ideal of the
quotient map has a contractible order complex, as verified by weak-point
reductions. The McCord–Quillen theorem transfers the homotopy type of the
order complex of the 29-point parent to the candidate. [Barmak,
*On Quillen's Theorem A for posets*, Theorem 1.1][quillen]

Deleting a beat point from the 28-point candidate gave a **27-point
witness** for the same row. To reproduce the poset, take the weak core of
the finite model of $\langle a,b,c\mid cbacb\rangle$ and form its product
with `circle_model()`. Relabel the product with `relabel` before taking its
weak core. On the resulting canonical 29-point poset, identify 1 with 15
using the cover contraction. Canonically relabel again and delete point 11.
The final canonical digest is `3d01102bdcae8cde152daae40864d1af9d2a827d`.

The reducer now tests this condition, and the dual condition on principal
upper ideals, on cover contractions of witnesses up to 200 points. For
a cover $a<b$, the only inverse lower ideals that need checking are
$\downarrow y\cup\downarrow b$ for $y>a$ with $y\not\ge b$. All other
inverse ideals are principal, including $\downarrow b$ for the merged
point. The reducer carries homotopy and homology coordinates through a
successful check. It recomputes the order and fixed-point coordinates.

## Running the search

```sh
uv run tools/finite_t0_neighbourhood.py run --jobs 4 --max-points 65 --cap 30 \
    --reduce-tests 15 --pres-tests 25 --state-dir work/finite-poset-study/CODEX-neighbourhood
uv run tools/finite_t0_neighbourhood.py stats \
    --state-dir work/finite-poset-study/CODEX-neighbourhood
```

The driver writes candidate rows and their reductions to separate JSONL
files. `NBHD-improvements.json` is the input to `finite_t0_reduce.py adopt`,
which re-evaluates the candidates before updating the best table. The
sampler now supplies the recorded construction to the evaluator, with the
mix and size bounds needed to replay combinations. A nested rule budget
preserves the sampler's outer CPU deadline.

The search results are computational. The updated witnesses still need
Lean certificates before publication.

[pr]: https://github.com/DRMacIver/topology-by-example/pull/356
[collapse]: https://www.sciencedirect.com/science/article/pii/S0001870807003271
[quillen]: https://arxiv.org/abs/1005.0538

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
