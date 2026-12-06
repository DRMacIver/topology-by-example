---
name: Stone–Čech compactification of $\mathbb{N}$ with two remainder points identified
aliases: ['Quotient of $\beta\mathbb{N}$ identifying two non-principal ultrafilters']
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.BetaNatIdentifiedPair.nontrivial
lean:
  type: TopologyByExample.BetaNatIdentifiedPair.Space
  module: TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
forms:
  subject: the quotient of $\beta\mathbb{N}$ identifying two non-principal ultrafilters
---
## Definition

Fix two distinct non-principal ultrafilters $p, q \in \beta\mathbb{N} \setminus \mathbb{N}$ extending the residue classes $\{4k : k \in \mathbb{N}\}$ and $\{4k + 1 : k \in \mathbb{N}\}$, respectively. Let $\sim$ be the equivalence relation on the [Stone–Čech compactification of the integers](../stone-cech-naturals/index.md) $\beta\mathbb{N}$ whose sole nontrivial equivalence class is $\{p, q\}$. The **quotient of $\beta\mathbb{N}$ identifying two non-principal ultrafilters** is the quotient space $X = \beta\mathbb{N} / {\sim}$ equipped with the quotient topology.

## Description

The quotient space $X = \beta\mathbb{N} / {\sim}$ is [compact](compact.md), [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md), and [separable](separable.md), and [contains a copy of $\beta\mathbb{N}$](contains-beta-nat.md). It [has no nontrivial convergent sequences](has-nontrivial-convergent-sequence.md), yet identifying $p$ and $q$ causes two disjoint cozero sets to share the identified point in their closures, so $X$ is [not an F-space](f-space.md).
