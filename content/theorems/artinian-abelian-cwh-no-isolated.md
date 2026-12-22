---
name: Closed points fixed by symmetries in collectionwise Hausdorff Artinian spaces
kind: implication
hypotheses: [artinian, collectionwise-hausdorff, abelian-homeomorphism-group, has-closed-point, ~has-isolated-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.AbelianHomeomorphismGroup.hfpp_cwh
---
## Statement

A [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[Artinian](../properties/artinian.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
a [closed point](../properties/has-closed-point.md) and no
[isolated point](../properties/has-isolated-point.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Write $U_x$ for the least open neighbourhood of $x$. For any homeomorphism
$f$, the sets $U_x$ and $U_{f(x)}$ meet. Indeed $U_x$ contains a minimal
nonempty open set $V$, which contains two distinct points since neither
is isolated. They are indistinguishable, so their transposition is a
homeomorphism. It commutes with $f$, so $f$ preserves the pair. Thus
$U_{f(x)}=f(U_x)$ also contains the pair.

If $x$ is closed, so is $f(x)$. Two distinct closed points form a
closed discrete set and hence admit disjoint open neighbourhoods.
This forces $f(x)=x$. $\blacksquare$
