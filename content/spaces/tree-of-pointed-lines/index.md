---
name: Tree of pointed real lines
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PointedWordTree (0 : ℝ)"
  module: TopologyByExample.Spaces.PointedWordTree
forms:
  subject: the tree of pointed real lines
---
## Definition

For a pointed space $(X,o)$ take all finite words in the letters
$X\setminus\{o\}$, including the empty word $\varnothing$.
For each word $p$ let $i_p:X\to T(X,o)$ take $o$ to $p$ and any
other letter $a$ to the word $pa$. Declare $U$ open if and only if
$i_p^{-1}(U)$ is open for every $p$.

The tree of pointed real lines is $T(\mathbb R,0)$. Each word is
the origin of a new line. A nonempty word also lies on the line
attached to its immediate predecessor.

## Description

The tree is [symmetrizable](symmetrizable.md) and
[locally arc connected](locally-arc-connected.md). Every nonempty
open set reaches arbitrarily large word lengths. This makes the
tree [meagre](second-category.md), and
[no point has a countable local $\pi$-base](countable-pi-character.md).

The tree [contracts](contractible.md) to its root by retracting
successive levels in reverse order, with the starting times
accumulating at zero. It [admits an H-space structure](h-space.md).
