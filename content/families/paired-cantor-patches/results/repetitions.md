---
name: 'Refinements from exact selections'
order: 19
when: [exact]
status: lean
lean: TopologyByExample.TwinPatches.System.ExactSelection.refinement
---
## Statement

If exact selections exist then every countable open cover of
$X$ has a countable clopen refinement.

## Proof

Write the complements of the cover as $F_n$, repeating terms
if the cover is finite. If $\bigcap_n\overline{p[F_n]}$ were
uncountable, repeat each $F_n$ infinitely often in one sequence.
An exact selection would converge, forcing its limit to belong
to each $F_n$ by the subsequence of occurrences of that set.
The complements have empty intersection. The common projected
limits are therefore countable and the [clopen refinement
lemma](refinement.md) applies. $\blacksquare$
