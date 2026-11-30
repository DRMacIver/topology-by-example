---
name: Indiscrete spaces
aliases: [indiscrete topology, trivial topology]
parameters: a set $X$
conditions:
  - {id: finite, statement: "$X$ is finite", lean: Finite X}
  - {id: nontrivial, statement: "$X$ has at least two points", lean: Nontrivial X}
lean:
  binders: "(X : Type u) [TopologicalSpace X] [IndiscreteTopology X]"
  space: X
  module: TopologyByExample.Theorems.Indiscrete
references:
  - {source: steen-seebach-2e, locator: "Example 4", note: "the indiscrete topology on any set with at least two points"}
forms:
  subject: an indiscrete space
---
## Definition

The **indiscrete topology** on a set $X$ is the topology whose only open sets are
$\emptyset$ and $X$. A space with this topology is an **indiscrete space**.

## Description

An [indiscrete](values/indiscrete.md) space is
[perfectly normal](../../theorems/indiscrete-perfectly-normal.md), and so
completely normal, normal, completely regular and regular. It is
[path connected](../../theorems/indiscrete-implies-path-connected.md),
[locally path connected](../../theorems/indiscrete-implies-locally-path-connected.md)
and [zero-dimensional](../../theorems/indiscrete-implies-zero-dimensional.md).
Once it [has two points](values/nontrivial.md), it is not T₀, since
[indiscrete T₀ spaces have at most one point](../../theorems/indiscrete-t0-implies-subsingleton.md):
no open set distinguishes two of its points.
[Every map into an indiscrete space is continuous](results/every-map-continuous.md), and
[every sequence in it converges to every point](results/every-sequence-converges.md).
