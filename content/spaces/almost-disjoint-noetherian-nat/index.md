---
name: Branch-closed Noetherian space on the binary tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.AlmostDisjointNoetherianNat
  module: TopologyByExample.Spaces.DomainTheorySpaces
forms:
  subject: the branch-closed Noetherian space on the binary tree
---
## Definition

The countable set $\{0, 1\}^{<\omega}$ of finite binary strings equipped with the topology whose proper closed sets are the finite unions of singletons and infinite branches $\{f|_{n} : n \in \mathbb{N}\}$ ($f \in \{0, 1\}^{\mathbb{N}}$).

## Description

Any two distinct branches of the full binary tree have finite intersection, so every descending chain of closed sets terminates in finitely many steps and the space is [T₁](t1.md) and [Noetherian](noetherian.md) — hence compact, coherent, and a d-space — on a [countable](countable.md), [infinite](finite.md) set. Every open set has finite intersection with every branch not omitted by it, and the complement of any finite union of branches is compact open, giving a [base of compact open sets](compact-open-basis.md) and local compactness. Yet the whole space is irreducible with no generic point, so it is [not well-filtered](well-filtered.md) and not sober. Because there are uncountably many branches, the space is [not first countable](first-countable.md) and [not Baire](baire.md).
