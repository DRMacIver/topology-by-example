---
name: 'A cube test for the transversal dichotomies in $\omega$-bounded groups'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy, admits-topological-group-structure, alpha-1, omega-bounded]
status: lean
lean: TopologyByExample.Alpha.Transversal.omega_criterion
---
## Statement

Write $2^{\mathfrak b}$ for the product of $\mathfrak b$ copies of the
discrete two-point space, where $\mathfrak b$ is the
[bounding number](bounding-dominating-splitting-numbers.md).
In an [$\omega$-bounded](../properties/omega-bounded.md)
[topological group](../properties/admits-topological-group-structure.md)
$G$ the following conditions are equivalent.

1. $G$ has the [full transversal dichotomy](../properties/full-transversal-dichotomy.md).
2. $G$ has the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).
3. $G$ has [$\alpha_1$](../properties/alpha-1.md).
4. $G$ contains no topological copy of $2^{\mathfrak b}$.

## Proof

*Necessity.* Either dichotomy [excludes the cube](transversal-cube.md).
Suppose $G$ omits this cube. For any closed separable subspace $C$
of $G$ there is a [compact subgroup containing $C$](omega-bounded-group-compact-subgroup.md).
This subgroup omits the cube, so it has
[weight below $\mathfrak b$](transversal-cube-compact-group.md).
Hence its character is below $\mathfrak b$, giving
[$\alpha_1$](character-bounding-number-alpha-one.md).
Thus $C$ [inherits $\alpha_1$](alpha-properties-hereditary.md).
By the [closed separable test](alpha-closed-separable-test.md)
$G$ has $\alpha_1$.

*Sufficiency.* $\alpha_1$ implies
[$\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md),
[$\alpha_2$](alpha-1-5-implies-alpha-2.md) and
[$\alpha_3$](alpha-2-implies-alpha-3.md). In particular, we get
the [full](alpha-1-5-implies-full-transversal-dichotomy.md) and
[partial](alpha-3-implies-partial-transversal-dichotomy.md)
dichotomies. $\blacksquare$
