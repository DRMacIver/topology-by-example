---
name: Pseudocompact extension of the acyclic presentation complex
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PseudoPresentation.Points
  module: TopologyByExample.Spaces.PseudoPresentation
forms:
  subject: the pseudocompact extension of the acyclic presentation complex
---
## Definition

Choose a point $o$ of the [acyclic presentation complex with a five-sheeted
cover](../five-sheet-presentation/index.md) $P$. Adjoin a disjoint set $D$
indexed by the real numbers. A set $U$ is open if

1. $U\cap P$ is open in $P$,
2. $o\in U$ implies $D\subseteq U$, and
3. $U\cap P\ne\varnothing$ implies that $D\setminus U$ is countable.

## Description

The [isolated points](has-isolated-point.md) of $D$ form a dense set.
All [continuous real functions are constant](strongly-connected.md),
so the space is [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md). The extension is [acyclic](acyclic.md)
and has [torsion in its fundamental group](torsion-free-fundamental-group.md).
