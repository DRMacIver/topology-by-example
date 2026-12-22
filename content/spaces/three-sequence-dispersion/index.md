---
name: "Three-sequence dispersion space"
construction: base
lean:
  type: TopologyByExample.ThreeSequenceDispersionSpace.Pt
  module: TopologyByExample.Spaces.ThreeSequenceDispersionSpace
forms:
  subject: the three-sequence dispersion space
---
## Definition

Take three disjoint countable sequences of isolated points $(a_n)_{n \in \mathbb{N}}$, $(b_n)_{n \in \mathbb{N}}$, and $(c_n)_{n \in \mathbb{N}}$ together with three additional points $u$, $v$, and $p$. A basic neighbourhood of $u$ consists of $u$ together with tails $\{a_n, b_n : n \ge N\}$; a basic neighbourhood of $v$ consists of $v$ together with tails $\{a_n, c_n : n \ge N\}$; and the only open neighbourhood of $p$ is the entire space.

## Description

The three-sequence dispersion space is countable, [semiregular](semiregular.md), [has a dispersion point](has-dispersion-point.md) (the generic point $p$), and is [not coherent](coherent.md).
