---
name: "Finite-support power of the fork"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ForkPower"
  module: TopologyByExample.Spaces.General.Bundle19
forms:
  subject: "the finite-support power of the fork"
---
## Definition

Let $\{a, b, c\}$ be the three-point space in which $a$ and $b$ are isolated and the only
neighbourhood of $c$ is the whole space. The underlying set consists of the functions
$x \colon \omega_1 \to \{a, b, c\}$ with $x(\alpha) \ne a$ for only finitely many $\alpha$. A set
$U$ is open when every $x \in U$ has a countable set $D \subseteq \omega_1$ such that $U$ contains
every $y$ with $y(\alpha) = x(\alpha)$ for all $\alpha \in D$ with $x(\alpha) \in \{a, b\}$.

## Description

Countably many such conditions combine into one, so the space is a [P-space](p-space.md), and its
compact subsets are [finite](anticompact.md). Moving coordinates to the common point $c$ gives a
contraction, so the space is [contractible](contractible.md) and
[locally path connected](locally-path-connected.md). It fails the
[countable chain condition](countable-chain-condition.md) and is
[meagre in itself](second-category.md).
