---
name: A space that is a $k_{\omega,3}$-space and has a σ-locally finite network has weight at most $\mathfrak{c}$
kind: implication
hypotheses:
- k-omega-3-space
- sigma-locally-finite-network
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T400
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T400 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [has a σ-locally finite network](../properties/sigma-locally-finite-network.md), then $X$ [has weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is Lindelöf](sigma-compact-implies-lindelof.md), [has a countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md), and [is hereditarily separable](countable-network-implies-hereditarily-separable.md). It follows that $X$ [is separable](hereditarily-separable-implies-separable.md), [is normal](normal-hausdorff-implies-normal.md), and [is pseudonormal](normal-implies-pseudonormal.md).

It follows that $X$ [is regular](t1-pseudonormal-implies-regular.md). Thus $X$ [has weight at most $\mathfrak{c}$](separable-regular-implies-weight-at-most-c.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and has a σ-locally finite network.
* [The Fort space of cardinality $2^{\mathfrak{c}}$](../spaces/fort-two-to-c/index.md) is a $k_{\omega,3}$-space and does not have weight at most $\mathfrak{c}$.
* [The $\ell^1$ space on $\mathcal{P}(\mathcal{P}(\mathbb{R}))$](../spaces/l1-supercontinuum/index.md) has a σ-locally finite network and does not have weight at most $\mathfrak{c}$.
