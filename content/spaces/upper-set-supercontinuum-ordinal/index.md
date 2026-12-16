---
name: Upper-set topology on the successor of the continuum
aliases: ['Alexandrov topology on $\mathfrak c^+$']
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.UpperSetSupercontinuumOrdinal.nonempty
lean:
  type: TopologyByExample.UpperSetSupercontinuumOrdinal.Space
  module: TopologyByExample.Theorems.General.Bundle23
forms:
  subject: the upper-set topology on the successor of the continuum
---
## Definition

Let $\kappa=\mathfrak c^+$ be the least cardinal strictly greater than
the continuum, viewed as its initial ordinal. Give $\kappa$ the **upper-set
topology**. A set $U$ is open if, whenever $\alpha\in U$ and
$\alpha\leq\beta<\kappa$, we have $\beta\in U$.

## Description

Every nonempty subset has a least element, so a single member of any open
cover of that subset covers it. Thus the space is [Noetherian](noetherian.md).
On the other hand, a dense set must be cofinal, so the
[density exceeds the continuum](density-at-most-c.md).
