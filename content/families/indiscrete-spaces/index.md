---
name: Indiscrete spaces
aliases: [indiscrete topology, trivial topology]
parameters: a set $X$
conditions:
  - {id: nontrivial, statement: "$X$ has at least two points", lean: Nontrivial X, property: "~subsingleton"}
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

An [indiscrete space](values/indiscrete.md), whatever the size of $X$, is
[compact](values/compact.md) and [second countable](values/second-countable.md),
since its only open sets are $\emptyset$ and $X$. It is
[perfectly normal](../../theorems/indiscrete-perfectly-normal.md), and so
[completely normal](../../theorems/perfectly-normal-implies-completely-normal.md) and
[normal](../../theorems/completely-normal-implies-normal.md). It is also
completely regular, since
[perfectly normal spaces are R₀](../../theorems/perfectly-normal-implies-r0.md) and
[normal R₀ spaces are completely regular](../../theorems/normal-r0-implies-completely-regular.md),
and hence [regular](../../theorems/completely-regular-implies-regular.md). It is
[path connected](../../theorems/indiscrete-implies-path-connected.md),
[locally path connected](../../theorems/indiscrete-implies-locally-path-connected.md)
and [zero-dimensional](../../theorems/indiscrete-implies-zero-dimensional.md).

These properties hold although the space may fail the weakest separation axiom. If $X$
[has at least two points](values/nontrivial.md), the space is not T₀, since
[indiscrete T₀ spaces have at most one point](../../theorems/indiscrete-t0-implies-subsingleton.md):
no open set distinguishes two of its points. So none of regularity, complete
regularity, normality, complete normality and perfect normality implies T₀.

The topology is as coarse as possible, which makes the continuous maps and the
convergent sequences easy to describe.
[Every map into an indiscrete space is continuous](results/every-map-continuous.md), and
[every sequence in it converges to every point](results/every-sequence-converges.md).
