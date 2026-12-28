---
name: A multiplication on a word tree with a pointed contraction
kind: general
concerns:
  properties: [h-space, contractible]
  spaces: [tree-of-pointed-lines]
status: lean
lean: TopologyByExample.PointedWordTree.admitsHSpaceStructure
---
## Statement

If a space $X$ admits a contraction to $o$ fixing $o$ throughout,
then its [word tree](../spaces/tree-of-pointed-lines/index.md)
$T(X,o)$ admits an H-space structure.

## Proof

The [lifted contraction](pointed-word-tree-contraction.md) fixes
the root throughout. Use the constant multiplication with value
the root. Both translations by the root are homotopic to the
identity relative to the root, as required. $\blacksquare$
