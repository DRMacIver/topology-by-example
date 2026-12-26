---
name: A Menger space of filter members
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨⟨Set.univ, Filter.univ_mem⟩⟩"}
lean:
  type: TopologyByExample.GapFilter.FiniteChoice.Example
  module: TopologyByExample.Spaces.PairAlphaGapExample
forms:
  subject: the Menger space of filter members
---
## Definition

Fix a [filter $\mathcal F$ with prescribed gaps and finite selections](../../theorems/gap-filter-finite-selections.md).
The points are the sets $A\in\mathcal F$. For a finite $t\subseteq\mathbb N$
put $[t]=\{A\in\mathcal F:t\subseteq A\}$. Basic open sets have the form
$[t]\setminus D$ where $D\subseteq\mathcal F$ is countable.

## Description

This space is [$\omega$-Menger](omega-menger.md).
Since it is also [anticompact](anticompact.md), it is
[$k$-Menger](../../theorems/anticompact-omega-menger-implies-k-menger.md).
The prescribed gaps give an [$\omega$-cover without a groupable $\omega$-subcover](omega-choose-groupable.md).

The space is [T₁](t1.md), and any two nonempty open sets [meet](hyperconnected.md). It is
[nowhere locally compact](nowhere-locally-compact.md) and
[not a Baire space](baire.md), and it has a
[retract that is not closed](closed-retracts.md).
