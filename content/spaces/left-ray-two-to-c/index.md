---
name: Left ray topology on $2^{\mathfrak{c}}$
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LeftRayTwoToC.nontrivial}
lean:
  type: TopologyByExample.LeftRayTwoToC
  module: TopologyByExample.Spaces.FrontierSpaces2
forms:
  subject: the left ray topology on $2^{\mathfrak{c}}$
---
## Definition

Equip the initial ordinal of cardinality $2^{\mathfrak{c}}$ with the lower-set (left-ray) topology: a subset $U$ is open if and only if whenever $b \in U$ and $a \le b$, we have $a \in U$. Thus the proper nonempty open sets are the initial segments $[0, \alpha)$ for nonzero ordinals $\alpha < 2^{\mathfrak{c}}$.

## Description

This space is [T₀](t0.md), [Alexandrov](alexandrov.md), [hyperconnected](hyperconnected.md) and [hereditarily separable](hereditarily-separable.md), has [cardinality $2^{\mathfrak{c}}$](cardinality-2-to-c.md), fails [T₁](t1.md) and is rigid, so it fails [nontrivial point stabilizers](nontrivial-point-stabilizers.md).
