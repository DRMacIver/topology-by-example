---
name: A space that is anticompact and a $k_{\omega,1}$-space does not have cardinality equal to $\mathfrak{c}$
kind: implication
hypotheses:
- anticompact
- k-omega-1-space
conclusion: ~cardinality-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T440
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T440 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md), then $X$ [does not have cardinality equal to $\mathfrak{c}$](../properties/cardinality-c.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is countable](anticompact-sigma-compact-implies-countable.md), and [has cardinality less than $\mathfrak{c}$](countable-implies-cardinality-less-than-c.md). Thus $X$ [does not have cardinality equal to $\mathfrak{c}$](cardinality-c-implies-not-cardinality-less-than-c.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is anticompact and has cardinality equal to $\mathfrak{c}$.
* [The empty space](../spaces/empty-space/index.md) is anticompact and is a $k_{\omega,1}$-space.
* [The circle](../spaces/circle/index.md) has cardinality equal to $\mathfrak{c}$ and is a $k_{\omega,1}$-space.
