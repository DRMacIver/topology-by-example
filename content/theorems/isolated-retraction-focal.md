---
name: A focal point from an isolated point in a path connected space
kind: implication
hypotheses: [cozero-complemented, t0, locally-relatively-compact, collectionwise-hausdorff, has-isolated-point, path-connected]
conclusion: has-focal-point
status: lean
lean: TopologyByExample.IsolatedRetraction.focal
---
## Statement

Let $X$ be a [cozero complemented](../properties/cozero-complemented.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space with an
[isolated point](../properties/has-isolated-point.md).
If $X$ is [path connected](../properties/path-connected.md),
then it has a [focal point](../properties/has-focal-point.md).

## Proof

The map $r$ taking each point to its unique closed specialisation
[retracts $X$ onto the Hausdorff subspace $Y$ of closed points](t0-collectionwise-hausdorff-locally-relatively-compact-connected-locally-connected-implies-sigma-connected.md).
The image of a compact neighbourhood of any $y\in Y$ is a compact
neighbourhood in $Y$ since $r$ fixes $Y$. Thus $Y$ is locally compact
Hausdorff, so continuous real functions separate its points.

For any such function $f$, the composite $f\circ r$ is
[constant on the path component of an isolated point](isolated-cozero-compact-closure-h-space.md)
$p$, by cozero complementation. Thus $r$ itself is constant on this
component. By path connectedness every point of $X$ therefore
specialises to $r(p)$. $\blacksquare$
