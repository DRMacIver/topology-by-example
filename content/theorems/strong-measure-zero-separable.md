---
name: Pseudometric spaces of strong measure zero are separable
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.StrongMeasureZero.separableSpace
concerns: {properties: [separable]}
---
## Statement

A pseudometric space which has
[strong measure zero](delta-strong-measure-zero.md) in itself is
[separable](../properties/separable.md).

## Proof

For each positive integer $m$, use the constant sequence of radii
$1/m$ to obtain a countable cover by balls. The centres of all
these covers form a countable dense set. Indeed, any ball of radius
greater than $1/m$ contains the centre of a member of the $m$th
cover that contains the centre of the given ball. $\blacksquare$
