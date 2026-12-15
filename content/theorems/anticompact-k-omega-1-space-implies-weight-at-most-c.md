---
name: A space that is anticompact and a $k_{\omega,1}$-space has weight at most $\mathfrak{c}$
kind: implication
hypotheses:
- anticompact
- k-omega-1-space
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T559
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T559 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md), then $X$ [has weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md) and [is countable](anticompact-sigma-compact-implies-countable.md). Thus $X$ [has weight at most $\mathfrak{c}$](countable-implies-weight-at-most-c.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is anticompact and is a $k_{\omega,1}$-space.
* [The rigid ordered tree](../spaces/rigid-ordered-tree/index.md) is anticompact and does not have weight at most $\mathfrak{c}$.
* [The Fort space of cardinality $2^{\mathfrak{c}}$](../spaces/fort-two-to-c/index.md) is a $k_{\omega,1}$-space and does not have weight at most $\mathfrak{c}$.
