---
name: 'Connected labels force constant maps on fibres'
order: 16
when: [rich]
status: lean
lean: TopologyByExample.FibrePatches.System.Rich.collapse
---
## Statement

Suppose $Y$ is connected. Every continuous map from $K$ into a
second countable Tychonoff space is constant on each full fibre
apart from countably many exceptions.

## Proof

By [continuity in the labels](continuity.md), the image of each
remaining fibre is countable and connected. If it contained two
distinct points, a continuous real function separating them would
give a countable connected subset of $\mathbb R$ containing two
different values. This is impossible. $\blacksquare$
