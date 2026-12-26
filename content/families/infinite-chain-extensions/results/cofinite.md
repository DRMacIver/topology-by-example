---
name: Co-sobriety for cofinite spaces
order: 23
when: [cofinite]
status: lean
lean: TopologyByExample.InfiniteChain.coSober_of_cofinite
---
## Statement

If $Z$ has the cofinite topology, $E$ is co-sober.

## Proof

In $Z$ [every subset is compact](../../cofinite-topology/results/every-subset-compact.md)
and saturated. Any set of at least two points splits into a singleton
and its complement in the set, so it fails to be $k$-irreducible.
The [criterion](co-sobriety.md) applies because the residual of each
nonempty open set is finite. $\blacksquare$
