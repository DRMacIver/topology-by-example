---
name: Acyclic simply connected spaces are aspherical
kind: implication
hypotheses: [acyclic, simply-connected]
conclusion: aspherical
status: lean
lean: TopologyByExample.asphericalSpace_of_acyclic_simplyConnected
---
## Statement

Every [acyclic](../properties/acyclic.md) [simply connected](../properties/simply-connected.md)
space is [aspherical](../properties/aspherical.md).

## Proof

Fix a basepoint $x$ in the space $X$. If some higher homotopy group is nontrivial,
let $n\ge 2$ be the least degree with $\pi_n(X,x)\ne 0$. Simple connectivity
and minimality make $X$ $(n-1)$-connected. The Hurewicz theorem identifies
$\pi_n(X,x)$ with $H_n(X;\mathbb Z)$, which vanishes by acyclicity.
This contradiction proves the assertion. $\blacksquare$
