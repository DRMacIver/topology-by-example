---
name: A space that is biconnected and a $k_{\omega,3}$-space has an abelian homeomorphism group
kind: implication
hypotheses:
- biconnected
- k-omega-3-space
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T201
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T201 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [has an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md) and [has at most one point](sigma-compact-t2-normal-biconnected-implies-subsingleton.md). Thus $X$ [has an abelian homeomorphism group](subsingleton-implies-abelian-homeomorphism-group.md). $\blacksquare$

## Examples

* [The one-point compactification of the rationals](../spaces/opc-rationals/index.md) does not have an abelian homeomorphism group and is biconnected.
* [The circle](../spaces/circle/index.md) does not have an abelian homeomorphism group and is a $k_{\omega,3}$-space.
* [The empty space](../spaces/empty-space/index.md) is biconnected and is a $k_{\omega,3}$-space.
