---
name: 'Quasi-sobriety of nodec spaces from separation of closed points'
kind: general
concerns:
  properties: [nodec, quasi-sober]
status: lean
lean: TopologyByExample.NodecSpace.quasiSober_of_closed_points
---
## Statement

A [nodec](../properties/nodec.md) space in which distinct closed points
have disjoint neighbourhoods is [quasi-sober](../properties/quasi-sober.md).

## Proof

Let $F$ be a nonempty irreducible closed set. If $F$ contains a
nonclosed point $x$, then
[$I_x=\operatorname{int}\overline{\{x\}}$ contains $x$](nodec-nonclosed-maximal.md).
Every open set meeting $F$ meets $F\cap I_x$ by irreducibility.
Consequently it meets $\overline{\{x\}}$ and hence contains $x$.
Thus $F=\overline{\{x\}}$.

If all points of $F$ are closed, there cannot be two distinct ones,
since disjoint open neighbourhoods of those points would violate
irreducibility. Then $F$ is a singleton and its point is generic. $\blacksquare$
