---
name: "ω-resolvable Δ-spaces are meagre"
kind: implication
hypotheses: [omega-resolvable, delta-set-space]
conclusion: ~second-category
status: lean
lean: TopologyByExample.OmegaResolvableSpace.not_secondCategory
---
## Statement

Every [ω-resolvable](../properties/omega-resolvable.md) [Δ-space](../properties/delta-set-space.md)
is [meagre](../properties/second-category.md).

## Proof

Let $(D_n)$ be a sequence of pairwise disjoint dense sets.
The sets $\bigcup_{m\ge n}D_m$ decrease to the empty set.
Expand them to open sets $U_n$ with empty intersection.
Each $U_n$ is dense, so the sets $X\setminus U_n$ are nowhere
dense and cover $X$. $\blacksquare$
