---
name: Joining a simply connected space at a point
kind: general
concerns:
  operators: [wedge]
  properties: [simply-connected, abelian-fundamental-group, finite-fundamental-group, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.WedgeAt.bijective_fundamentalGroup_map_inr
---
## Statement

Let $X$ and $Y$ be [T₁ spaces](../properties/t1.md), with $x\in X$
and $y\in Y$. Suppose $x$ and $y$ have open neighbourhoods $A$ and $B$
respectively which contract to these points, keeping the points fixed
throughout. Form $X\vee Y$ by identifying $x$ with $y$. If $X$ is
[simply connected](../properties/simply-connected.md), then for every
$w\in Y$ the inclusion $j$ induces an isomorphism
$$
j_*:\pi_1(Y,w)\longrightarrow\pi_1(X\vee Y,j(w)).
$$

## Proof

The open sets $U=X\vee B$ and $V=A\vee Y$ cover the wedge.
The contractions on $A$ and $B$ agree at the joining point. Pasting
them on the two closed pieces of $A\vee B$ contracts $U\cap V$.
Extending each contraction by the identity on the opposite summand
gives deformation retractions of $U$ and $V$ onto $X$ and $Y$.
In particular $U$ is simply connected.

Subdivide any loop at $j(w)$ into finitely many subpaths lying in $U$
or $V$. The first and last subpaths may be taken in $V$. Each run
through $U$ between successive visits to $V$ has endpoints in the
path connected overlap. Replace it by a path in that overlap.
Simple connectivity of $U$ makes this a homotopy relative to the endpoints.
The resulting loop lies in $V$, so it deforms into $Y$ fixing its basepoint.
This proves surjectivity. Collapsing $X$ to $y$ gives a left inverse to $j$
and hence injectivity. $\blacksquare$
