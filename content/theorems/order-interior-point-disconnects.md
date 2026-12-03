---
name: Deleting a point between two others disconnects an ordered space
kind: general
status: lean
lean: TopologyByExample.BookOrderTopology.not_isPreconnected_punctured
references:
  - {source: steen-seebach-2e, locator: 'Example 39, item 9, p. 68'}
---
## Statement

Let $X$ carry the order topology of a linear order, and suppose $a < p < b$ in $X$. Then the subspace $X \setminus \{p\}$ is disconnected.

## Proof

The open rays $\{x \in X : x < p\}$ and $\{x \in X : x > p\}$ are disjoint open subsets of $X$, hence open in $X \setminus \{p\}$. Because the order is linear, their union is $X \setminus \{p\}$. Both sets are nonempty, containing $a$ and $b$ respectively, so $X \setminus \{p\}$ is not connected. $\blacksquare$
