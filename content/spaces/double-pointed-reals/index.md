---
name: Double pointed reals
aliases: [doubled real line, double pointed real line]
cross_ids:
  steen-seebach: [62]
  pi-base: S000054
construction:
  operator: product
  args: [real-line, indiscrete-pair]
lean:
  type: ℝ × WithTopology Bool ⊤
  module: TopologyByExample.Spaces.General.Bundle15
references:
  - {source: steen-seebach-2e, locator: "Example 62, pp. 84–85", note: "defined as the product of the real line with the two-point indiscrete space"}
forms:
  subject: the double pointed real line
---
## Definition

The **double pointed reals** are the product $\mathbb{R} \times \{0, 1\}$ of the
[real line](../real-line/index.md) with the
[two-point indiscrete space](../indiscrete-pair/index.md). Each real number $x$ is doubled into
the two points $(x, 0)$ and $(x, 1)$, and the open sets are the sets $U \times \{0, 1\}$ with $U$
open in $\mathbb{R}$. Everything below holds equally with any indiscrete space of at least two
points in place of $\{0, 1\}$.

## Description

No open set separates the two points of a pair, so the space is
[not T₀](../../theorems/product-t0.md). Apart from this the open sets are those of the real line,
each taken twice, and the space keeps the real line's properties that do not need points to be
distinguished: it is [second countable](../../theorems/product-second-countable.md),
[regular](../../theorems/product-regular.md),
[perfectly normal](../../theorems/product-indiscrete-perfectly-normal.md),
[path connected](../../theorems/product-path-connected.md),
[locally path connected](../../theorems/product-locally-path-connected.md) and
[of second category](../../theorems/product-indiscrete-second-category.md).

Doubling makes the space [limit point compact](../../theorems/product-indiscrete-limit-point-compact.md):
a set containing $(x, 0)$ has $(x, 1)$ as an accumulation point, and the other way round. It is
not countably compact, since the sets $(-n, n) \times \{0, 1\}$ form an open cover with no finite
subcover; so without the T₁ axiom limit point compactness does not imply countable compactness.
