---
name: Generic points in Alexandrov $T_0$ spaces are isolated
kind: implication
hypotheses: [has-generic-point, t0, alexandrov]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.HasGenericPoint.isolated_of_t0_alexandrov
cross_ids:
  pi-base: [T000609]
---
## Statement

An Alexandrov $T_0$ space with a generic point has an isolated point.

## Proof

A generic point $p$ lies in every nonempty open set. For each other
point $q$, the $T_0$ axiom therefore gives an open set containing $p$
but missing $q$. Hence the intersection of all open neighbourhoods of
$p$ is $\{p\}$, which is open by the Alexandrov property. $\blacksquare$
