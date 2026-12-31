---
name: Double-pointed Fortissimo space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.DoublePointedFortissimo.nontrivial}
lean:
  type: TopologyByExample.DoublePointedFortissimo
  module: TopologyByExample.Spaces.FrontierSpaces2
forms:
  subject: the double-pointed Fortissimo space
---
## Definition

Take the disjoint union of $\omega_1$ and two distinguished points $\infty_0, \infty_1$. A subset $U$ is open if and only if whenever $\infty_i \in U$ (for $i \in \{0, 1\}$), the complement $\omega_1 \setminus U$ is countable. Thus every point of $\omega_1$ is isolated, while each limit point has cocountable neighbourhoods in $\omega_1$.

## Description

The space is [T₁](t1.md), has [all countable subsets closed](countable-sets-closed.md) and is [strongly paracompact](strongly-paracompact.md), but is not [Hausdorff](t2.md) and fails [connected quasicomponents](connected-quasicomponents.md).
