---
name: A normal Fréchet–Urysohn space with metrizable separable subspaces and uncountably tight square
kind: general
concerns:
  properties: [normal, t1, tychonoff-space, frechet-urysohn, sequential, countable-tightness, first-countable, separable, metrizable]
status: lean
lean: TopologyByExample.FrechetGap.profile
---
## Statement

Form the [wedge](gap-wedge-paired-test.md) from the
[graphs of the coherent functions](coherent-graph-gap.md).
It is normal, $T_1$, Tychonoff,
[Fréchet–Urysohn](../properties/frechet-urysohn.md), sequential and
[countably tight](../properties/countable-tightness.md). It is not
first countable. Every separable subspace is countable and metrizable,
and the square fails countable tightness.

## Proof

*Separation.* All singleton complements are open. Of two disjoint
closed sets, one misses the common point $p$ and hence is clopen.
This gives normality, and Urysohn's lemma gives complete regularity.

*Convergence.* If $p$ lies in the closure of a set missing it, the
complement fails a neighbourhood test. Choose distinct exceptional
labels for that test. Their points converge to $p$ by the same test.
All other closure points are reached by constant sequences.
The [Fréchet–Urysohn implication](frechet-urysohn-implies-sequential.md)
and [sequential implication](sequential-implies-countable-tightness.md)
give the two weaker conclusions.

*Subspaces and square.* A dense set must contain every isolated point,
so a separable subspace is countable. Apply the
[metrizability argument](gap-wedge-small-subspaces.md) and the
[square obstruction](gap-wedge-square.md). First countability would
pass to the square by taking products of basic neighbourhoods and
would give countable tightness there. $\blacksquare$
