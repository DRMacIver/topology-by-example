---
name: Vanishing of positive homology from vanishing of positive homotopy groups
kind: general
concerns:
  properties: [aspherical, trivial-first-homology, torsion-free-homology]
status: lean
lean: TopologyByExample.ComponentHomology.vanishing
---
## Statement

If $\pi_n(X,x)$ is trivial for every $x\in X$ and $n\ge 1$, then
$H_n(X;R)=0$ for every commutative ring $R$ and every $n\ge 1$.

## Proof

Each path component has trivial positive homotopy groups. Indeed,
a homotopy of based cubes starting in that component stays in it,
as each point traces out a path.

Apply the [simplex coning argument](simply-connected-aspherical-implies-acyclic.md)
separately within each path component, choosing one vertex per component.
Every singular simplex lies in a single path component, as do all its faces.
Consequently the cones give an operator $C$ on singular chains over $R$
with $\partial C+C\partial=1$ in positive degrees. Each cycle $z$ of positive
degree is the boundary of $Cz$. $\blacksquare$
