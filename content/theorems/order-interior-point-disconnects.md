---
name: Deleting a point between two others disconnects an ordered space
kind: general
status: lean
lean: TopologyByExample.BookOrderTopology.not_isPreconnected_punctured
references:
  - {source: steen-seebach-2e, locator: 'Example 39, item 9, p. 68'}
---
## Statement

Let $X$ carry the order topology of a linear order, and suppose $a<p<b$
in $X$. Then the subspace $X\setminus\{p\}$ is disconnected.

## Proof

The open rays $\{x:x<p\}$ and $\{x:x>p\}$ are disjoint and cover the
punctured space. They are both nonempty, since they contain $a$ and $b$
respectively, and so give a separation. $\blacksquare$
