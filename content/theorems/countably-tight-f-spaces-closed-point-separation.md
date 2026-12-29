---
name: Separating closed points of F-spaces with countable tightness
kind: general
concerns:
  properties: [core-compact, weakly-locally-compact, pseudonormal, t0, f-space, countable-tightness, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.PseudonormalSpace.collectionwiseHausdorff_of_countablyTight
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md)
[$T_0$](../properties/t0.md) [F-space](../properties/f-space.md)
of [countable tightness](../properties/countable-tightness.md).
If $X$ is [core-compact](../properties/core-compact.md) or
[weakly locally compact](../properties/weakly-locally-compact.md),
it is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

In the [core-compact case](core-compact-f-space-countable-tightness-closed-cozeros.md)
every cozero set is closed. The same holds
[in the weakly locally compact case](f-space-k1-closed-cozeros.md),
since weak local compactness
[implies the $k_1$ property](weakly-locally-compact-implies-k1-space.md).

Every zero set is therefore clopen, giving strong zero-dimensionality.
Countable tightness also makes the
[components open](closed-cozeros-countable-tightness-open-components.md).
This gives the desired separation in both the
[core-compact](core-compact-closed-points-open-components-imply-collectionwise-hausdorff.md)
and [weakly locally compact](weakly-locally-compact-closed-points-open-components-imply-collectionwise-hausdorff.md)
cases. $\blacksquare$
