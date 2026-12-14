---
value: false
status: lean
lean: TopologyByExample.Wild.PTubeP.hspace
---
Suppose the union $Y$ has a multiplication with homotopy unit $e$.
Write $r$ for the retraction onto $X$ at height zero and $p=r(e)$.
Deform the inclusion to a map $j:X\to Y$ taking $p$ to $e$.
Indeed, the fibre over $p$ is an interval possibly with cylinders
attached at the endpoints. Join $p$ to $e$ within that fibre and use
the homotopy extension property at $p$, which can be taken as a
vertex by homogeneity. Then $rj$ is homotopic to the identity
relative to $p$. Multiplying the images under $j$ and applying $r$
yields a multiplication on $X$ with homotopy unit $p$, by following
the induced unit homotopies with this relative homotopy. Restrict to the surface factor through $p$
and project back to obtain a multiplication with homotopy unit on the surface. This contradicts the [absence of such a multiplication on the real projective plane](../real-projective-plane/h-space.md). $\blacksquare$
