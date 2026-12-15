---
name: A space that is anticompact and a $k_{\omega,1}$-space has cardinality less than $2^{\mathfrak c}$
kind: implication
hypotheses:
- anticompact
- k-omega-1-space
conclusion: cardinality-less-than-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T413
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T413 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md), then $X$ [has cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is countable](anticompact-sigma-compact-implies-countable.md), and [has cardinality less than $\mathfrak{c}$](countable-implies-cardinality-less-than-c.md). It follows that $X$ [has cardinality at most $\mathfrak{c}$](cardinality-less-than-c-implies-cardinality-at-most-c.md).

Thus $X$ [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md). $\blacksquare$

## Examples

* [Novak's space](../spaces/novak-space/index.md) is anticompact and does not have cardinality less than $2^{\mathfrak c}$.
* [The empty space](../spaces/empty-space/index.md) is anticompact and is a $k_{\omega,1}$-space.
* [The continuum cube](../spaces/continuum-cube/index.md) does not have cardinality less than $2^{\mathfrak c}$ and is a $k_{\omega,1}$-space.
