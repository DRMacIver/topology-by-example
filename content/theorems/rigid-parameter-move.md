---
name: Moving a point to the parameter section
kind: general
concerns:
  properties: [path-connected, contractible]
  spaces: [rigid-parameter-space]
status: lean
lean: TopologyByExample.GateRigid.to_section
---
## Statement

For every $b$ in the [rigid parameter space](../spaces/rigid-parameter-space/index.md)
there exists a continuous self-map $f$ homotopic to the identity
with $f(b)=s(p(b))$.

## Proof

Work independently in each cell. Write $(v,u)$ for the value of
the cell at $b$. Choose $z\in S^1$ with $z^2=v$, taking $z=u$ on
the rim. Choose $k\in\mathbb C$ such that $u+k(v-u^2)=z$. Off the
rim divide by $v-u^2$, and on the rim take $k=0$.

Apply the homotopy
$$
(w,y)\longmapsto(w,y+tk(w-y^2)),\qquad 0\le t\le1.
$$
It fixes the rim pointwise. Then follow a path from $1$ to $z^{-1}$
in the circle, acting at $a$ along the path by
$(w,y)\mapsto(a^2w,ay)$. This preserves the rim and ends by
sending $(v,z)$ to $(1,1)$. The chosen paths and constants are
fixed for each cell. The simultaneous maps are continuous by the
product topology and keep the parameters unchanged. $\blacksquare$
