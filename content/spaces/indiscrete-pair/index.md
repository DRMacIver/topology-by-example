---
name: Indiscrete space with at least two points
aliases: [two-point indiscrete space, indiscrete topology on two points, trivial topology on two points]
family: indiscrete-spaces
hypothesis: [nontrivial]
example: "the two-point set $\\{0, 1\\}$"
witness: {X: WithTopology Bool ⊤}
cross_ids:
  steen-seebach: [4]
  pi-base: S000004
construction: base
lean:
  module: TopologyByExample.Spaces.IndiscretePair
references:
  - {source: steen-seebach-2e, locator: "Example 4", note: "the indiscrete topology on any set with at least two points, a family that includes this space"}
forms:
  subject: the indiscrete space with at least two points
---
## Definition

An indiscrete space with at least two points: a set $X$ with two distinct points whose only open
sets are $\emptyset$ and $X$. Its example is the two-point set $\{0, 1\}$; every indiscrete space
with at least two points, finite or infinite, has the same properties.

## Description

The space is [compact](../../families/indiscrete-spaces/values/compact.md) and
[second countable](../../families/indiscrete-spaces/values/second-countable.md). It is
[indiscrete](../../families/indiscrete-spaces/values/indiscrete.md) and
[has at least two points](../../families/indiscrete-spaces/values/nontrivial.md), so it is
not T₀, since
[indiscrete T₀ spaces have at most one point](../../theorems/indiscrete-t0-implies-subsingleton.md):
no open set distinguishes two of its points. Since
[T₁ spaces are T₀](../../theorems/t1-implies-t0.md), it is not T₁, and so it is neither
[Hausdorff](../../theorems/t2-implies-t1.md) nor
[Urysohn](../../theorems/urysohn-implies-t2.md), nor metrizable, since
[metrizable spaces are Hausdorff](../../theorems/metrizable-implies-t2.md).

Nevertheless it is
[perfectly normal](../../theorems/indiscrete-perfectly-normal.md), being indiscrete, and so
[completely normal](../../theorems/perfectly-normal-implies-completely-normal.md)
and [normal](../../theorems/completely-normal-implies-normal.md). It is also
completely regular, since
[perfectly normal spaces are R₀](../../theorems/perfectly-normal-implies-r0.md) and
[normal R₀ spaces are completely regular](../../theorems/normal-r0-implies-completely-regular.md),
and hence [regular](../../theorems/completely-regular-implies-regular.md). So none
of regularity, complete regularity, normality, complete normality and perfect
normality implies T₀.

Being indiscrete, it is
[path connected](../../theorems/indiscrete-implies-path-connected.md),
[locally path connected](../../theorems/indiscrete-implies-locally-path-connected.md)
and [zero-dimensional](../../theorems/indiscrete-implies-zero-dimensional.md), but it
is not totally disconnected, since
[totally disconnected spaces are T₁](../../theorems/totally-disconnected-implies-t1.md).
So zero-dimensionality does not imply total disconnectedness without T₀.

[Every map into it is continuous](../../families/indiscrete-spaces/results/every-map-continuous.md), and
[every sequence in it converges to every point](../../families/indiscrete-spaces/results/every-sequence-converges.md).
