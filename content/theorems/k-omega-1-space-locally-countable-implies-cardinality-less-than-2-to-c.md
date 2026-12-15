---
name: A space that is a $k_{\omega,1}$-space and locally countable has cardinality less than $2^{\mathfrak c}$
kind: implication
hypotheses:
- k-omega-1-space
- locally-countable
conclusion: cardinality-less-than-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T572
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T572 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is locally countable](../properties/locally-countable.md), then $X$ [has cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [is countable](locally-countable-lindelof-implies-countable.md). It follows that $X$ [has cardinality less than $\mathfrak{c}$](countable-implies-cardinality-less-than-c.md) and [has cardinality at most $\mathfrak{c}$](cardinality-less-than-c-implies-cardinality-at-most-c.md).

Thus $X$ [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The continuum cube](../spaces/continuum-cube/index.md) does not have cardinality less than $2^{\mathfrak c}$ and is a $k_{\omega,1}$-space.
* [The strong ultrafilter topology](../spaces/strong-ultrafilter/index.md) does not have cardinality less than $2^{\mathfrak c}$ and is locally countable.
* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,1}$-space and is locally countable.
