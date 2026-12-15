---
name: A space that has countable $\pi$-weight and is a $k_{\omega,3}$-space has weight at most $\mathfrak{c}$
kind: implication
hypotheses:
- countable-pi-weight
- k-omega-3-space
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T576
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T576 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has countable $\pi$-weight](../properties/countable-pi-weight.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [has weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md).

## Proof

$X$ [is separable](countable-pi-weight-implies-separable.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is normal](normal-hausdorff-implies-normal.md), and [is pseudonormal](normal-implies-pseudonormal.md).

It follows that $X$ [is regular](t1-pseudonormal-implies-regular.md). Thus $X$ [has weight at most $\mathfrak{c}$](separable-regular-implies-weight-at-most-c.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) has countable $\pi$-weight and is a $k_{\omega,3}$-space.
* [The strong ultrafilter topology](../spaces/strong-ultrafilter/index.md) has countable $\pi$-weight and does not have weight at most $\mathfrak{c}$.
* [The Fort space of cardinality $2^{\mathfrak{c}}$](../spaces/fort-two-to-c/index.md) is a $k_{\omega,3}$-space and does not have weight at most $\mathfrak{c}$.
