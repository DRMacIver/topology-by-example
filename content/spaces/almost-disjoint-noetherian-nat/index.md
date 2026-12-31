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

Two distinct branches have only finitely many words in common. Thus each
nonempty open set misses only finitely many branches and contains all but
finitely many words of every other branch.

This [countably](countable.md) [infinite](finite.md) [T₁](t1.md) space is
[Noetherian](noetherian.md) and has a [base of compact open sets](compact-open-basis.md).
It is [not well-filtered](well-filtered.md). No point is isolated, so the
complements of the singletons form a countable family of dense open sets
with empty intersection. Hence the space is [not Baire](baire.md).

The space is [not first countable](first-countable.md). It satisfies
[$\alpha_3$](alpha-3.md) but [fails $\alpha_2$](alpha-2.md), and
in particular [fails $\alpha_1$](alpha-1.md).
