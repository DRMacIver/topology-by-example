---
value: true
status: lean
lean: TopologyByExample.OrdinalEndpoint.hClosed
---
## Proof

The open ordinal subspace is Hausdorff. For each ordinal $\alpha$ the
open initial segment $[0,\alpha]$ and its open complement separate
$\alpha$ from $p$.

Given an open cover, choose a member $U$ containing $p$. For some
$\alpha$ it contains all successors greater than $\alpha$. These
are dense in $(\alpha,\omega_1)$, so the closure of $U$ contains
this whole tail. Finitely many more members cover the
[compact initial segment](../omega-one/results/closed-initial-segments-compact.md)
$[0,\alpha]$. The closures of the chosen members cover the space.
$\blacksquare$
