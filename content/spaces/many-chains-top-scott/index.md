---
name: Countably many chains with a common top
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop
  module: TopologyByExample.Spaces.General.Bundle02
forms:
  subject: countably many chains with a common top
---
## Definition

Take countably many copies of $\mathbb N$ and put a single greatest
element $\top$ above all of them. Write $(m,k)$ for the point of height
$k$ on chain $m$. Points on different chains are incomparable.
Equip this ordered set with the [Scott topology](scott.md).

Each nonempty open set contains $\top$ and a tail of every chain.
Equivalently, its points other than $\top$ are those $(m,k)$ with
$k\ge f(m)$, for some $f:\mathbb N\to\mathbb N$.

## Description

This [countable](countable.md) space is [sober](sober.md) and
[coherent](coherent.md). The common top belongs to every nonempty
open set, making the space [hyperconnected](hyperconnected.md) and
[Baire](baire.md).

Each compact set meets only finitely many chains, so the space is
[not compact](compact.md). In fact [core-compactness fails](core-compact.md)
because a cover can be chosen to miss a prescribed point of each
sufficiently late chain at every finite stage.
