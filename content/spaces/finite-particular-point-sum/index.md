---
name: Sum of finite particular-point spaces
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FinitePointSum.Space
  module: TopologyByExample.Spaces.FinitePointSum
forms:
  subject: the sum of finite particular-point spaces
---
## Definition

For each $n\in\mathbb N$, let $X_n$ be an $(n+1)$-point set with a
distinguished point $p_n$. Its open sets are the empty set and all
subsets containing $p_n$. Equivalently, $X_n$ is the
[closed extension](../../operators/closed-extension.md) of the discrete
space on $n$ points. Take the topological sum of these spaces.

## Description

This [$T_0$](t0.md) space has a [locally finite base](locally-finite-base.md).
The sizes of closures of singletons distinguish
[infinitely many homeomorphism orbits](finitely-many-orbits.md).
