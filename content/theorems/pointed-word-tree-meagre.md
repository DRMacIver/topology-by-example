---
name: Category of a pointed word tree
kind: general
concerns:
  properties: [second-category, t1]
  spaces: [tree-of-pointed-lines]
status: lean
lean: TopologyByExample.PointedWordTree.isMeagre_univ
---
## Statement

Let $o$ be a nonisolated point of a $T_1$ space $X$. The
[word tree](../spaces/tree-of-pointed-lines/index.md) $T(X,o)$
is meagre.

## Proof

Words of length at most $n$ form a closed set, since the
[padded coordinate](pointed-word-tree-branches.md) at position
$n$ is then $o$ and conversely. If $p$ belongs to an open set,
its preimage under $i_p$ contains a letter other than $o$, so
the open set contains a longer word. Iteration gives arbitrarily
long words. Thus every finite stage has empty interior, and their
countable union covers the tree. $\blacksquare$
