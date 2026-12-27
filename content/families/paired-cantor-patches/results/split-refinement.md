---
name: 'Clopen refinements on two slices'
order: 20
when: [split, slice]
status: lean
lean: TopologyByExample.TwinPatches.System.SliceSelection.refinement
---
## Statement

If the system is split with exact selections on each slice,
every countable open cover of $X$ has a countable clopen refinement.

## Proof

For the closed complements $F_n$ of the cover, fix one clopen
slice $L$ and apply the [repetition argument](repetitions.md) to
$F_n\cap L$. It only uses selections from subsets of $L$.
Thus $\bigcap_n\overline{p[F_n\cap L]}$ is countable. Apply the
[clopen refinement lemma](refinement.md) and intersect its sets
with $L$. These clopen sets cover $L$ and each misses some $F_n$.
Combine the two countable families. $\blacksquare$
