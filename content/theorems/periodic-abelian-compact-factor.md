---
name: A compact factor with dense orbits from a nonconstant real function
kind: general
concerns: {properties: [connected, lindelof, pseudocompact, finitely-many-orbits, torsion-homeomorphism-group, abelian-homeomorphism-group, strongly-connected]}
status: lean
lean: TopologyByExample.HomeoGroups.AbelianOrbit.nontrivial_factor
---
## Statement

Suppose $X$ is [connected](../properties/connected.md),
[Lindelöf](../properties/lindelof.md) and
[pseudocompact](../properties/pseudocompact.md).
Suppose the group $G$ of homeomorphisms of $X$ is
[abelian](../properties/abelian-homeomorphism-group.md) and
[torsion](../properties/torsion-homeomorphism-group.md), with
[only finitely many orbits](../properties/finitely-many-orbits.md).
If a continuous function $f\colon X\to\mathbb R$ is nonconstant, there
is a compact connected subspace of $\mathbb R^G$ with at least two
points on which $G$ acts by homeomorphisms with finitely many orbits,
all dense.

## Proof

Define $p(x)(g)=f(gx)$ and let $K=p[X]$. The map $p$ is continuous
and its identity coordinate is $f$, so $K$ is connected and contains
at least two points. It is a completely regular Lindelöf pseudocompact
space. Hence it is [paracompact](regular-lindelof-implies-paracompact.md),
therefore [metacompact](paracompact-implies-metacompact.md), and so
[compact](completely-regular-pseudocompact-metacompact-implies-compact.md).

For $h\in G$ the coordinate permutation
$(h\cdot z)(g)=z(gh)$ takes $p(x)$ to $p(hx)$. This gives the
desired action on $K$. The images of finitely many orbit
representatives still meet every orbit. Each nonempty open subset
of $K$ contains a nonempty cozero set by complete regularity.
The preimage of that cozero set
[meets every orbit in $X$](abelian-periodic-cozero-orbits.md).
Hence every orbit in $K$ is dense. $\blacksquare$
