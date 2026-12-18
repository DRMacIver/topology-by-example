---
name: Scattered locally compact second-countable Hausdorff spaces are ordinal spaces
kind: implication
hypotheses: [scattered, locally-compact, second-countable, t2]
conclusion: ordinal-space
status: lean
lean: TopologyByExample.Characterisations.ordinalTopologySpace_of_scattered_locallyCompact_secondCountable_t2
---
## Statement

Every [scattered](../properties/scattered.md), [locally compact](../properties/locally-compact.md), [second-countable](../properties/second-countable.md), [Hausdorff](../properties/t2.md) space is an [ordinal space](../properties/ordinal-space.md).

## Proof

Every scattered second-countable space is countable, and a locally compact second-countable Hausdorff space is metrizable and zero-dimensional. If $X$ is compact, it is a countable compact Hausdorff space and hence an ordinal space by the Mazurkiewicz–Sierpiński theorem. Otherwise $X$ is non-compact and admits a countable exhaustion by compact open sets, which decomposes $X$ into a countable disjoint union $\bigsqcup_{n \in \mathbb{N}} K_n$ of nonempty compact open subspaces. Each $K_n$ is a countable compact Hausdorff space and therefore homeomorphic to a successor ordinal $[0, \alpha_n]$; concatenating these well-orders in order of $n \in \mathbb{N}$ gives a well-ordering of $X$ whose order topology agrees with the topological sum topology on $\bigsqcup_n K_n = X$. $\blacksquare$
