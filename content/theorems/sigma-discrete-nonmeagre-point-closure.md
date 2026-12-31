---
name: Point closures in nonmeagre subsets of σ-discrete spaces
kind: general
concerns: {properties: [sigma-discrete, second-category, baire]}
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.exists_mem_interior_closure_singleton
---
## Statement

Every nonmeagre subset $A$ of a
[σ-discrete](../properties/sigma-discrete.md) space contains a point
$x$ such that $x\in\operatorname{int}\overline{\{x\}}$.

## Proof

Intersect $A$ with the members of a countable cover by discrete
sets. Some intersection $D$ is somewhere dense, since otherwise
$A$ would be meagre. Choose $x\in D\cap\operatorname{int}\overline D$
and an open set $W$ meeting $D$ only in $x$. Then
$W\cap\operatorname{int}\overline D$ is an open neighbourhood of $x$
contained in $\overline{\{x\}}$. Indeed, every open neighbourhood
of a point of this intersection meets $D$ inside $W$.
$\blacksquare$
