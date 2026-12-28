---
name: 'Almost discrete spaces are $\Delta$-spaces'
kind: implication
hypotheses: [almost-discrete]
conclusion: delta-set-space
status: lean
lean: TopologyByExample.DeltaSetSpace.of_almostDiscrete
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space is a
[$\Delta$-space](../properties/delta-set-space.md).

## Proof

Let $p$ be the unique nonisolated point. Given a decreasing sequence
$(H_n)$ of subsets of $X$ with empty intersection, choose $k$ with
$p\notin H_k$. For $n\ge k$ the set $H_n$ is a union of open singletons.
Expand the first $k$ terms to $X$ and keep the rest unchanged. The
resulting open sets still have empty intersection. $\blacksquare$
