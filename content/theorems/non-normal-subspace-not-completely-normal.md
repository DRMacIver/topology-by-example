---
name: A space with a subspace that is not normal is not completely normal
kind: general
status: lean
lean: TopologyByExample.not_completelyNormalSpace_of_isInducing
concerns:
  properties: [completely-normal, normal]
---
## Statement

Let $e : Y \to X$ be a map such that the open sets of $Y$ are exactly the
preimages $e^{-1}(U)$ of the open sets $U$ of $X$ (for instance the inclusion of
a subspace). If $Y$ is not [normal](../properties/normal.md), then $X$ is not
[completely normal](../properties/completely-normal.md).

## Proof

If $X$ were completely normal, then so would be $Y$, by the theorem that
[subspaces of completely normal spaces are completely normal](subspace-completely-normal.md),
and then $Y$ would be normal, since
[completely normal spaces are normal](completely-normal-implies-normal.md).
$\blacksquare$
