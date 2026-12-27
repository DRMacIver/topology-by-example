---
name: Removing a homotopically unstable point from a contractible space
kind: general
concerns:
  properties: [metrizable, contractible, weakly-contractible]
status: lean
lean: TopologyByExample.UnstablePoint.SmallPushes.weak
---
## Statement

Let $X$ be a [contractible](../properties/contractible.md) metric space
and $a$ a [homotopically unstable point](unstable-point-localization.md).
Then $X\setminus\{a\}$ is
[weakly contractible](../properties/weakly-contractible.md).

## Proof

The last map of a deformation missing $a$ takes $a$ to a point of
$X\setminus\{a\}$. Every map from a sphere to $X\setminus\{a\}$ has
compact image and contracts in $X$. Hence it
[contracts in the punctured space](unstable-point-compact-tests.md).
$\blacksquare$
