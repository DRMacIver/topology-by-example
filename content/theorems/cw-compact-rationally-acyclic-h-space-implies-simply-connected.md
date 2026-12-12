---
name: Rationally acyclic compact CW H-spaces are simply connected
kind: implication
hypotheses: [cw-complex, compact, rationally-acyclic, h-space]
conclusion: simply-connected
status: lean
lean: TopologyByExample.CWComplexes.cw_rationallyAcyclic_hSpace_simplyConnected
---
## Statement

Every [rationally acyclic](../properties/rationally-acyclic.md)
[compact](../properties/compact.md) [CW-complex](../properties/cw-complex.md)
that [admits an H-space structure](../properties/h-space.md) is
[simply connected](../properties/simply-connected.md).

## Proof

Let $X$ be such a space with multiplication $\mu$ and unit $e$ up to homotopy.
Its fundamental group is abelian, so it is isomorphic to $H_1(X;\mathbb Z)$.
This group is finitely generated and torsion, hence finite.
Write $q:E\to X$ for the universal cover, of degree $d$.

Each deck transformation $g$ is homotopic to the identity.
Indeed, lift the two unit homotopies relative to $e$ backwards, starting with the identity
of $E$. The resulting maps $A,D:E\to E$ cover left and right multiplication
by $e$, respectively, and fix the fibre over $e$ pointwise.
Choose $a$ over $e$ and a path $\gamma$ from $a$ to $ga$.
Lift the homotopy
$$
(t,y)\longmapsto\mu(q(\gamma(t)),q(y))
$$
starting with $A$. At $y=a$ the lift is $D\gamma$, by uniqueness, so its
endpoint there is $ga$. The endpoint map and $gA$ therefore agree at $a$
and have the same projection. Hence they agree everywhere. This gives
$A\simeq gA$, and $A\simeq\mathrm{id}_E$ gives the claim.

On singular chains, send each simplex of $X$ to the sum of all its lifts.
Each lift of a face extends uniquely to a lift of the simplex, so this
transfer commutes with boundary. Projection followed by transfer is the
sum of the deck transformations. On rational homology it is therefore
$d$ times the identity, and it factors through $H_*(X;\mathbb Q)$.
It follows that $E$ is rationally acyclic.

A compact CW-complex has finitely many cells, each of which lifts to $d$
cells. The alternating cell count gives $\chi(E)=d\chi(X)$. Both Euler
characteristics are one by rational acyclicity, so $d=1$. $\blacksquare$
