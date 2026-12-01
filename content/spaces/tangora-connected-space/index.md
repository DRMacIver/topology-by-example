---
name: Tangora's connected space
cross_ids:
  steen-seebach: [133]
  pi-base: S000130
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Tangora
  module: TopologyByExample.Spaces.TangoraProperties
forms:
  subject: Tangora's connected space
references:
  - {source: steen-seebach-2e, locator: 'Example 133, pp. 150–151'}
  - {source: pi-base, locator: S000130}
---
## Definition

Partition the real line into the dyadic rationals $A=\{m/2^n:m\in\mathbb Z,\ n\geq0\}$, the remaining rationals $B$, and the irrationals $C$. The dyadic meshes have arbitrarily small spacing, so $A$ is dense in the usual real line. The translate $A+1/3$ lies in $B$, since the difference of two dyadics is dyadic and $1/3$ is not dyadic. Thus $B$ is dense as well.

**Tangora's connected space** refines the Euclidean topology by declaring $A$, $B$, and every set $\{c\}\cup(I\cap\mathbb Q)$ open, where $c\in C$ and $I$ is an open interval containing $c$. At a point of $A$ the sets $I\cap A$ form a neighbourhood base, and at a point of $B$ the sets $I\cap B$ do. At $c\in C$ the displayed neighbourhoods form a base.

The space is [connected](connected.md), although [two closed totally disconnected sets cover it](results/closed-cover.md). Every [compact subset is countable](results/compact-subsets.md).
