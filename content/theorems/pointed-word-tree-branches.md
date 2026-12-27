---
name: Each branch of a word tree is a copy of the pointed space
kind: general
concerns:
  properties: [t2]
  spaces: [tree-of-pointed-lines]
status: lean
lean: TopologyByExample.PointedWordTree.isEmbedding_branch
---
## Statement

For every pointed space $(X,o)$ and each word $p$, the map
$i_p:X\to T(X,o)$ in the [word tree construction](../spaces/tree-of-pointed-lines/index.md)
is a topological embedding.

## Proof

Pad each word by an infinite tail of $o$'s, numbering positions
from zero. The resulting map to $X^{\mathbb N}$ is continuous.
On the branch at $q$ the coordinate at position $|q|$ is the
identity on $X$ and the others are constant. Thus every coordinate
is continuous on every branch and hence on the whole tree. Reading
position $|p|$ is a continuous left inverse of $i_p$, which itself
is continuous by definition. $\blacksquare$
