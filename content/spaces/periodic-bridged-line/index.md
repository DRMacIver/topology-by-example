---
name: Periodic bridged line
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LineBridges.Example.PeriodicLine
  module: TopologyByExample.Spaces.LineBridges.Profile
forms:
  subject: the periodic bridged line
---
## Definition

Take $S=\{r\sqrt2:r\in\mathbb Q\}$.
In each row $s\in S$ use the marks $p_{sn}=s+q_n$. Here
$(q_n)$ is the following enumeration of the rationals.
Choose an enumeration $(r_n)$ of the nonintegral rationals without
repetition and put
$$
q_{3n}=n,\qquad q_{3n+1}=-n-1,\qquad q_{3n+2}=r_n.
$$
Distinct elements of $S$ have irrational difference, so all marks are distinct.

Keep the ordinary real line open. Add one point $b_{sn}$ for each
row and each $n\in\mathbb N$. Its basic neighbourhoods are
$$
\{b_{sn}\}\cup(p_{sn}-\epsilon,p_{sn})
           \cup(p_{s,n+1},p_{s,n+1}+\epsilon)
\qquad(\epsilon>0).
$$

## Description

The [homeomorphism group](results/group.md) is isomorphic to
$(\mathbb Q,+)$. It acts [freely](nontrivial-point-stabilizers.md).
Every point of the old real line has a
[dense orbit](results/orbits.md), yet each bridge is isolated in its
orbit. In particular the group is
[discrete in the compact-open topology](compact-open-homeo-group.md).

Using [only nonnegative integer multiples of $\sqrt2$](../rigid-bridged-line/index.md)
instead gives a rigid space.
