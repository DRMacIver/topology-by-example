---
name: Simultaneous selection for a sequence of topologies
kind: general
concerns:
  properties: [countable, finite, toronto]
status: lean
lean: TopologyByExample.TorontoStudy.simultaneous
---
## Statement

For a sequence $(\tau_i)_{i\in\mathbb N}$ of topologies on an infinite
set $X$, there are distinct points $x_n$ such that for each $n$
the tail $\{x_m:m\ge n\}$ is [Toronto](../properties/toronto.md)
in every $\tau_i$ with $i\le n$.

## Proof

By the [Ginsburg–Sands theorem](ginsburg-sands-toronto.md) take a
countably infinite Toronto subspace $S_0$ for $\tau_0$. Inductively
choose a countably infinite $S_{i+1}\subseteq S_i$ that is Toronto
for $\tau_{i+1}$, applying the same theorem in the subspace $S_i$.

Pick $x_n\in S_n$ avoiding the finitely many earlier choices.
When $i\le n$, the tail from $n$ onwards is a countably infinite
subset of $S_i$. Thus it is homeomorphic to $S_i$ for $\tau_i$. $\blacksquare$
