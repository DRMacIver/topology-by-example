---
name: 'An exact weight threshold for the five $\alpha$-properties of dyadic compacta'
kind: general
concerns:
  properties: [dyadic, alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_alpha_iff
---
## Statement

For a [dyadic](../properties/dyadic.md) compactum $X$ and any
$k\in\{1,1.5,2,3,4\}$, $X$ has $\alpha_k$ if and only if its weight
is less than the [bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$.

## Proof

If the weight is below $\mathfrak b$, then the basic open sets
containing each point give a local base of size below $\mathfrak b$.
This [gives $\alpha_1$](character-bounding-number-alpha-one.md).
This implies each of the other four properties by the implications
[$\alpha_1\Rightarrow\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md),
[$\alpha_{1.5}\Rightarrow\alpha_2$](alpha-1-5-implies-alpha-2.md),
[$\alpha_2\Rightarrow\alpha_3$](alpha-2-implies-alpha-3.md) and
[$\alpha_3\Rightarrow\alpha_4$](alpha-3-implies-alpha-4.md).

Conversely, $\mathfrak b$ is
[uncountable](bounding-number-bounds.md) and
[regular](bounding-number-regular.md). If the weight is at least
$\mathfrak b$, then $X$ [contains a copy of $2^{\mathfrak b}$](regular-weight-dyadic-cube.md).
This cube [fails all five properties](power-alpha-properties.md).
Each property passes to subspaces since a witnessing set lies inside
the union of the given sets, and convergence to a point of a subspace
is the same there as in the ambient space. Thus $X$ also fails all
five properties. $\blacksquare$
