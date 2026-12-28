---
name: ω-resolvability of the cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: omega-resolvable
status: lean
lean: TopologyByExample.CofiniteRefinement.omegaResolvable_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) of $X$
is [ω-resolvable](../properties/omega-resolvable.md) if and only if
$X$ is.

## Proof

Given a sequence of pairwise disjoint dense sets in $X$, partition
its indices into countably many infinite sets. Take the union of
the dense sets within each group. These unions are pairwise disjoint,
and every nonempty open set meets each union in infinitely many
points. Thus the unions remain dense after finite deletions.

Conversely, any dense set in the finer topology is dense in the
original topology. $\blacksquare$
