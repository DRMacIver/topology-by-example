---
name: Vanishing Euler characteristic for H-spaces with finitely generated homology
kind: implication
hypotheses: [path-connected, h-space, finitely-generated-homology, ~rationally-acyclic]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.CWComplexes.hSpace_fg_not_rational_eulerZero
lean_proof: TopologyByExample.CWComplexes.hSpace_fg_not_rational_eulerZero h4
---
## Statement

Suppose that $X$ is [path connected](../properties/path-connected.md),
[admits an H-space structure](../properties/h-space.md) and has
[finitely generated total homology](../properties/finitely-generated-homology.md).
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

Rational homology is finite-dimensional in total. Indeed, clearing
denominators makes any rational cycle integral after multiplying
by a positive integer. The images of any generators for integral
homology therefore span rational homology in the same degree.
In particular, vanishing in high degrees passes to rational homology.

The H-space unit gives a basepoint, so failure of rational acyclicity
gives a least positive degree $m$ with nonzero rational homology.
Apply the [graded trace argument](cw-compact-connected-h-space-not-contractible-implies-euler-zero.md)
over $\mathbb Q$. For a class $z$ of degree $m$ paired to one with
a dual class, multiplication by $z$ and cap product with the dual
give operators $M,D$ satisfying
$$
  DM-(-1)^mMD=1.
$$
This identity uses path connectedness, minimality of $m$ and the
unit homotopies. Finite-dimensionality in total suffices for the
alternating trace, which vanishes on the left by cyclicity and
equals the Euler characteristic on the right. $\blacksquare$
