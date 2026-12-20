---
property: fixed-point-property
value: true
when: [no-sphere]
status: lean
lean: TopologyByExample.CWProducts.fpp
lean_proof: "(TopologyByExample.CWProducts.fpp m).mpr (by simpa using h_no_sphere)"
---
When $Y$ is rationally acyclic, the Lefschetz number of any self-map is one.
Otherwise $Y$ is a product of $P$ with a rationally acyclic space. The
[deformation retraction](../index.md) and projection give the rational
cohomology ring $\mathbb Q[u]/(u^3)$ with $|u|=2$. If a self-map sends
$u$ to $du$, its Lefschetz number is $1+d+d^2>0$. In either case the
Lefschetz fixed-point theorem applies to the compact CW-complex. $\blacksquare$
