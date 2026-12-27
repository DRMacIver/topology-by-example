---
name: A chain of upper lexicographic segments
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UpperLexChain.Space
  module: TopologyByExample.Spaces.UpperLexChain
forms:
  subject: the chain of upper lexicographic segments
---
## Definition

Let $A$ be the [upper lexicographic initial segment](../upper-lexicographic-initial-segment/index.md)
with maximum $0$. Take disjoint copies $A_n$ for $n\in\mathbb N$ and
add a point $p_n$ to each copy. Write $B_n=A_n\cup\{p_n\}$.

Declare $U$ open if each $U\cap A_n$ is open in $A_n$ and
$$
p_n\in U\quad\Longrightarrow\quad
A_n\subseteq U\ \text{ and }\ 0_{n+1}\in U,
$$
where $0_{n+1}$ is the maximum of $A_{n+1}$. These conditions are
preserved by arbitrary unions and finite intersections.

## Description

Each point has a neighbourhood with
[compact closure](locally-relatively-compact.md). Yet this
[P-space](p-space.md) has
[no nonempty compact set of countable character](has-compact-set-of-countable-character.md).
