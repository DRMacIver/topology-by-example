---
name: The small diagonal criterion for a product
kind: general
concerns: {properties: [small-diagonal, t1, countable]}
status: lean
lean: TopologyByExample.SmallDiagonal.prod_iff
---
## Statement

For nonempty $X,Y$, the [product](../operators/product.md)
$X\times Y$ has a [small diagonal](../properties/small-diagonal.md) if and only if both factors have [small diagonals](../properties/small-diagonal.md)
and each factor is [T₁](../properties/t1.md) whenever the other is
uncountable.

## Proof

Each factor embeds into the product, so
[inherits the property](small-diagonal-injections.md). If $X$ is not T₁,
choose distinct points $x,z$ with $z\in\overline{\{x\}}$. For every
$y\in Y$, the pair $((x,y),(z,y))$ has a diagonal point in its closure.
There are [only countably many such pairs](small-diagonal-specialisation.md),
so $Y$ is countable. Interchange the factors for the other necessity.

Conversely, apply the [separating maps test](small-diagonal-separating-maps.md)
to the two projections. Each has a T₁ target or countable fibres. $\blacksquare$
