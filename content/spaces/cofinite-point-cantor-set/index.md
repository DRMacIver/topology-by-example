---
name: 'Cofinite-point extension of the Cantor set'
aliases: []
construction:
  operator: cofinite-point
  args: [cantor-set]
forms:
  subject: 'the cofinite-point extension of the Cantor set'
---
## Definition

Let $X$ be [the Cantor set](../cantor-set/index.md).
Form the [cofinite-point extension](../../operators/cofinite-point.md) by adjoining a point $p$. The open sets are the open subsets of $X$ together with the sets $U \cup \{p\}$ for which $U$ is open in $X$ and $X \setminus U$ is finite.

## Description

The extension is [compact](../../theorems/cofinite-point-compact.md). In any open cover, a member containing $p$ leaves only finitely many points to cover.
