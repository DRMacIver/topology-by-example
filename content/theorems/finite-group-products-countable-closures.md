---
name: Countable closures obstruct complete Baireness in subgroups of finite group powers
kind: general
concerns:
  properties: [admits-topological-group-structure, completely-baire, baire, t2]
status: lean
lean: TopologyByExample.LuzinBoolean.not_completelyBaire
---
## Statement

Let $G$ be an infinite [Hausdorff](../properties/t2.md) abelian
[topological group](../properties/admits-topological-group-structure.md)
admitting a topological embedding by a homomorphism into a power $D^I$
of a finite group $D$ with a topology. If the closure in $G$ of every
countable subset is countable, then $G$ is
[not completely Baire](../properties/completely-baire.md).

## Proof

Generate a subgroup from a countably infinite set and take its closure
$H$ in $G$. The generated subgroup is countable, so $H$ is a countably
infinite closed subgroup.

No point of $H$ is isolated. Indeed, a neighbourhood of $x\in H$
contains all points of $H$ agreeing with $x$ on a suitable finite set of
coordinates. Only finitely many restrictions to those coordinates are
possible. Thus some distinct $p,q\in H$ agree on them, and $x+(p-q)$ is
a second point of the neighbourhood.

Every singleton of $H$ is consequently closed and nowhere dense.
Together they express $H$ as a countable union of nowhere dense subsets
of itself, so this closed subspace fails to be [Baire](../properties/baire.md).
$\blacksquare$
