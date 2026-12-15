---
name: A space that is a $k_{\omega,1}$-space and locally countable does not have cardinality equal to $\mathfrak{c}$
kind: implication
hypotheses:
- k-omega-1-space
- locally-countable
conclusion: ~cardinality-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T498
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T498 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is locally countable](../properties/locally-countable.md), then $X$ [does not have cardinality equal to $\mathfrak{c}$](../properties/cardinality-c.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [is countable](locally-countable-lindelof-implies-countable.md). It follows that $X$ [has cardinality less than $\mathfrak{c}$](countable-implies-cardinality-less-than-c.md).

Thus $X$ [does not have cardinality equal to $\mathfrak{c}$](cardinality-c-implies-not-cardinality-less-than-c.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) has cardinality equal to $\mathfrak{c}$ and is a $k_{\omega,1}$-space.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has cardinality equal to $\mathfrak{c}$ and is locally countable.
* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,1}$-space and is locally countable.
