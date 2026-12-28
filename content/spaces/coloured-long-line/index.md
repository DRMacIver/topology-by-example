---
name: The long line with finite colour deletions
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ColouredLongLine.Space
  module: TopologyByExample.Spaces.ColouredLongLine
forms:
  subject: the long line with finite colour deletions
---
## Definition

Take the [long line](../long-line/index.md) $\Lambda$ and choose a
colouring $c:\Lambda\to\mathbb N$ such that each colour class is
dense. Such a colouring exists by the
[criterion for ω-resolvability](../../theorems/omega-resolvable-countable-pi-character-test.md).
Indeed $\Lambda$ is [first countable](../long-line/first-countable.md)
and every nonempty open set contains a nondegenerate interval.
Give points outside the chosen disjoint dense sets colour zero.

A base for the refined topology consists of $U\setminus E$, with
$U$ open in $\Lambda$ and $c[E]$ finite. Finite intersections have
the same form since a union of two such exceptional sets uses only
finitely many colours.

## Description

The refinement is [σ-closed-discrete](sigma-closed-discrete.md) and
[selectively sequentially pseudocompact](selectively-sequentially-pseudocompact.md).
[Every point remains a cut point](cut-point-space.md).
