---
name: Double pointed cocountable topology
aliases: [double pointed countable complement topology, doubled cocountable topology]
cross_ids:
  steen-seebach: [21]
  pi-base: S000018
construction:
  operator: product
  args: [cocountable-reals, indiscrete-pair]
lean:
  type: TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤
  module: TopologyByExample.Spaces.RealAndMetric.Bundle05
references:
  - {source: steen-seebach-2e, locator: "Example 21, pp. 50–51", note: "defined as the product of the countable complement topology on an uncountable set with the two-point indiscrete space"}
forms:
  subject: the double pointed cocountable topology
---
## Definition

The **double pointed cocountable topology** is the product $X \times \{0, 1\}$ of an
uncountable set $X$ with the
[cocountable topology](../../families/cocountable-topology/index.md) and the
[two-point indiscrete space](../indiscrete-pair/index.md); for instance
$X = \mathbb{R}$. Each point $x$ of $X$ is doubled into the two points $(x, 0)$ and
$(x, 1)$, and the open sets are $\emptyset$ and the sets $U \times \{0, 1\}$ with
$X \setminus U$ countable. Everything below holds for every uncountable $X$.

## Description

No open set separates the two points $(x, 0)$ and $(x, 1)$ of a pair, so the space is
[not T₀](../../theorems/product-t0.md). Apart from this, doubling the points changes little: the open sets are those of
the cocountable topology, each taken twice, so the space is still
[hyperconnected](../../theorems/product-hyperconnected.md),
[Lindelöf](../../theorems/product-lindelof-compact-factor.md),
[not separable](../../theorems/product-separable-first-factor.md) and
[of second category](../../theorems/product-indiscrete-second-category.md).

One property does change. The cocountable topology is not limit point compact, since a
countably infinite set is closed and has no limit point. In the doubled space, a set
containing a point $(x, 0)$ has $(x, 1)$ as a limit point, and the other way round, so
every nonempty set has a limit point and the space is
[limit point compact](../../theorems/product-indiscrete-limit-point-compact.md). It is not
countably compact: for distinct points $a_0, a_1, \dots$ of $X$, the open sets
$U_n = (X \setminus \{a_m : m \ge n\}) \times \{0, 1\}$ increase with $n$ and cover
the space, but $U_n$ misses $(a_n, 0)$, so no finitely many of them cover it. Since
[limit point compact T₁ spaces are countably compact](../../theorems/t1-limit-point-compact-implies-countably-compact.md),
this can only happen in a space that is not T₁.
