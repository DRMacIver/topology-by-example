---
name: Weak contractibility on subspaces with nonempty interior
kind: general
concerns: {properties: [weakly-contractible]}
status: lean
lean: TopologyByExample.DirectedSpecialization.weakContractible_of_interior
---
## Statement

If any two points of $X$ have a common upper bound in the
[specialisation preorder](directed-specialisation-countable-limits.md),
then every subspace with nonempty interior is
[weakly contractible](../properties/weakly-contractible.md).

## Proof

Let $u$ be an interior point of the subspace $S$. For $x,y\in S$
choose an upper bound $z$ of $x,y$ and then an upper bound $w$
of $z,u$. Every open neighbourhood of $u$ contains $w$, so $w$
lies in $S$. The specialisation preorder restricts to the subspace
because singleton closures restrict by intersection. Thus $w$
is an upper bound in $S$ of $x,y$. Every sphere is separable,
so [each map from a sphere contracts in $S$](directed-specialisation-separable-nullhomotopy.md).
$\blacksquare$
