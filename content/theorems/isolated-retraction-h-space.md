---
name: A homotopy unit from the closed specialisation of an isolated point
kind: implication
hypotheses: [cozero-complemented, t0, locally-relatively-compact, collectionwise-hausdorff, has-isolated-point, open-path-components]
conclusion: h-space
status: lean
lean: TopologyByExample.IsolatedRetraction.hSpace
---
## Statement

Let $X$ be a [cozero complemented](../properties/cozero-complemented.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space with an
[isolated point](../properties/has-isolated-point.md).
If its [path components are open](../properties/open-path-components.md),
then it admits an [H-space structure](../properties/h-space.md).

## Proof

The path component $P$ of the isolated point is clopen. As in the
[proof for path connected spaces](isolated-retraction-focal.md),
the retraction onto the closed points is constant on $P$.
Its common value $e$ belongs to $P$ since $P$ is closed, and every
neighbourhood of $e$ contains $P$.

For a pair in $P\times P$ take the product to be $e$. Otherwise
return the first argument outside $P$. These rules are continuous
on clopen pieces. Both translations by $e$ collapse $P$ to $e$ and
fix its complement. Taking this map at time zero and the identity
at positive times gives a homotopy fixing $e$. It is continuous
at time zero since every neighbourhood of $e$ contains $P$.
$\blacksquare$
