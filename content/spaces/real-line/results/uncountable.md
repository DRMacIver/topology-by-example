---
name: The real line is uncountable
status: lean
lean: TopologyByExample.RealLine.not_countable
order: 2
references:
  - {source: willard, locator: "25.2", note: "second category spaces"}
---
## Statement

The set $\mathbb{R}$ is uncountable.

## Proof

The line is [completely metrizable](../completely-metrizable.md), so it is a
Baire space, since
[completely metrizable spaces are Baire spaces](../../../theorems/completely-metrizable-implies-baire.md);
being nonempty, it is of second category, since
[nonempty Baire spaces are of second category](../../../theorems/baire-nonempty-implies-second-category.md).
That is, $\mathbb{R}$ is not the union of countably many nowhere dense sets.
Each singleton $\{x\}$ is closed, and it has empty interior, since every open
interval about $x$ contains other points. So each singleton is nowhere dense. If
$\mathbb{R}$ were countable, it would be the union of countably many singletons,
which is impossible. $\blacksquare$
