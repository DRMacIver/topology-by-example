---
name: Closedness of the projection
order: 1
status: lean
lean: TopologyByExample.PinchedCylinder.isClosedMap_mk
---
## Statement

The quotient map $q:X\times\mathbb R\to P(d)$ is closed.

## Proof

Let $F$ be closed in $X\times\mathbb R$. To get $q^{-1}(q(F))$, add to $F$ each pair $\{(d_n,n),(d_{n+1},n)\}$ that meets it. Each pair is closed. The pairs form a locally finite family, since a neighbourhood bounded above in height meets only finitely many of them. Thus $q^{-1}(q(F))$ is closed, so $q(F)$ is closed by the quotient topology. $\blacksquare$
