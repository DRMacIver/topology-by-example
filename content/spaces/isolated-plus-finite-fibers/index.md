---
name: Isolated points with finite indiscrete fibres
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IsolatedPlusFiniteFibers
  module: TopologyByExample.Spaces.FrontierSpaces4
forms:
  subject: the disjoint union of isolated points and finite indiscrete fibres
---
## Definition

Take the disjoint union of a countable set of points $\{a_k : k \in \mathbb{N}\}$ and, for each $n \in \mathbb{N}$, a finite set $F_n = \{b_{n, 0}, \dots, b_{n, n}\}$ of size $n + 1$. Define the projection $p : X \to \mathbb{N}$ by $p(a_k) = 2k$ and $p(b_{n, j}) = 2n + 1$, and equip $X$ with the topology induced by $p$ from the discrete topology on $\mathbb{N}$. Thus the open sets are precisely the preimages $p^{-1}(V)$ for $V \subseteq \mathbb{N}$, making every fibre a clopen indiscrete subspace.

## Description

This space is a [B-space](b-space.md) and [regular](regular.md), but has [infinitely many homeomorphism orbits](finitely-many-orbits.md) and is not [limit point compact](limit-point-compact.md).
