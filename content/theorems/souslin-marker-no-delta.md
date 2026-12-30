---
name: The Souslin tree with marker tails fails the Δ property
kind: general
concerns: {properties: [delta-set-space, second-countable]}
status: lean
lean: TopologyByExample.ProjectiveTree.Data.not_delta
---
## Statement

In the [Souslin tree construction with marker
tails](souslin-colours-realization.md) with a second-countable
colour space, the resulting space is never a
[Δ-space](../properties/delta-set-space.md).

## Proof

Fix one colour $t$ and choose disjoint unbounded sets $S_k$ of
levels of that colour, one for each natural number. This is
possible because the levels of colour $t$ form an unbounded
subset of $\omega_1$. Put
$$
H_n=\{x:h(x)\in\bigcup_{k\ge n}S_k\}.
$$
The $H_n$ decrease to the empty set.

Suppose $H_n\subseteq V_n$ with each $V_n$ open. Use the
[open-set argument for high cones](souslin-colours-factor.md)
simultaneously on all $V_n$. Take a cone beyond a common bound
for their heights. In it membership in $V_n$ depends only on
the colour. There is a node in this cone at a level in $S_n$,
so every node of colour $t$ there belongs to $V_n$. This holds
for every $n$, giving a common point. $\blacksquare$
