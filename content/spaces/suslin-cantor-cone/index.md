---
name: The Cantor cone with Suslin height
aliases: []
construction: base
requires: [binary-souslin-tree]
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree
  module: TopologyByExample.Spaces.SuslinCantorCone
forms: {subject: the Cantor cone with Suslin height}
references:
- source: handbook-set-theoretic-topology
  locator: "Chapter 6, Proposition 3.8, p. 252; Lemma 6.2, p. 266; Theorem 6.6, p. 268"
  note: "source components for the Suslin interval; the cone is an additional construction"
---
## Definition

Assume [that a normal binary Souslin tree exists](../../axioms/binary-souslin-tree.md), and let $L_0$ be the resulting [nowhere-separable Suslin line](../suslin-line/index.md). Fix two points $a < b$ in $L_0$ and let $S = [a, b] = \{x \in L_0 : a \le x \le b\}$ with the subspace topology (which coincides with the order topology on $S$, since $L_0$ is densely ordered). Let $C = \{0, 1\}^{\mathbb{N}}$ be the [Cantor set](../cantor-set/index.md) with the product topology.

The **Cantor cone with Suslin height** $X$ is obtained from the product $C \times S$ by collapsing the closed subset $C \times \{a\}$ to a single point $v$ and making no other identifications, equipped with the quotient topology. Let $q : C \times S \to X$ denote the quotient map, and call $v = q(C \times \{a\})$ the *apex* of the cone.

Three structural features of $X$ follow directly from the quotient construction:

- The second projection $(c, s) \mapsto s$ is constant on $C \times \{a\}$ and therefore descends to a continuous surjection $h : X \to S$, called the *height map*, with $h^{-1}(\{a\}) = \{v\}$.
- For each $c \in C$, the continuous map $s \mapsto q(c, s)$ from $S$ into $X$ has image $q(\{c\} \times S)$, called the *radial fibre* over $c$; every radial fibre contains $v$.
- The complement $X \setminus \{v\}$ has open saturated preimage $C \times (a, b]$, on which $q$ is injective; hence $q$ restricts to a homeomorphism from $C \times (a, b]$ onto the open subspace $X \setminus \{v\}$, called the *open cylinder*.

## Description

The cone $X$ is [compact](compact.md), [Hausdorff](results/t2.md) and [perfectly normal](perfectly-normal.md). It is [connected](connected.md), yet [totally path disconnected](totally-path-disconnected.md) and [not biconnected](biconnected.md). It is [not locally connected](locally-connected.md), because its open cylinder projects openly onto the Cantor set, and [not separable](separable.md), because the height map surjects continuously onto the nonseparable interval $S$; in particular it has [no σ-locally finite base](results/sigma-locally-finite-base.md).
