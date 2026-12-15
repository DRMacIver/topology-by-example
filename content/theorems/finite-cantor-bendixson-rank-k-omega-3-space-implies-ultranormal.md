---
name: A space that has finite Cantor-Bendixson rank and is a $k_{\omega,3}$-space is ultranormal
kind: implication
hypotheses:
- finite-cantor-bendixson-rank
- k-omega-3-space
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T767
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T767 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has finite Cantor-Bendixson rank](../properties/finite-cantor-bendixson-rank.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is T₁](t2-implies-t1.md). It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is pseudonormal](normal-implies-pseudonormal.md), and [is regular](t1-pseudonormal-implies-regular.md).

It follows that $X$ [is zero-dimensional](regular-normal-finite-cantor-bendixson-rank-implies-zero-dimensional.md), [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), and [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md). It follows that $X$ [is σ-compact](hemicompact-implies-sigma-compact.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md).

Thus $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has finite Cantor-Bendixson rank and is a $k_{\omega,3}$-space.
* [The cross fan](../spaces/cross-fan/index.md) has finite Cantor-Bendixson rank and is not ultranormal.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is not ultranormal.
