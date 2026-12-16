---
name: 'Quasicomponents of GO-spaces are connected'
kind: implication
hypotheses: [go-space]
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.quasicomponents_go
---
## Statement

Quasicomponents of GO-spaces are connected.

## Proof

Suppose $x<y$ lie in different components. Then $[x,y]$ is disconnected. Separate it by
relatively open sets induced by open sets $A,B$, with $x\in A$. Take any $z\in B\cap[x,y]$. The
sets $$(-\infty,x)\cup((-\infty,z)\cap A),\qquad (z,\infty)\cup((x,\infty)\cap B)$$ are disjoint
and cover the space. They are open because the rays in a GO-space are open. The first contains
$x$ and the second contains $y$, so the two points lie in different quasicomponents. $\blacksquare$
