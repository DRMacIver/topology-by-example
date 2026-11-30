---
name: The point $\infty$ is a dispersion point
status: lean
lean: TopologyByExample.OpcRationals.dispersion_point
order: 3
references:
  - {source: steen-seebach-2e, locator: "Example 35, item 5, p. 63", note: "the dispersion point"}
---
## Statement

The space $X^*$ is not the union of two disjoint nonempty open sets, and every
subset of $X^* \setminus \{\infty\}$ that is not the union of two disjoint
nonempty sets open in it has at most one point. That is, $\infty$ is a
*dispersion point* of $X^*$: a point of a connected space whose removal leaves a
totally disconnected space.

## Proof

*$X^*$ is connected.* Let $X^* = C \cup D$ with $C$ and $D$ disjoint and open,
and say $\infty \in C$. Then $C$ is a neighbourhood of $\infty$, so it is
[dense](neighbourhoods-of-infinity-dense.md). It is also closed, as the
complement of $D$, so $C = X^*$ and $D$ is empty.

*Connected subsets of $\mathbb{Q}$ have at most one point.* The set
$X^* \setminus \{\infty\}$ is $\mathbb{Q}$ with its usual topology. Let
$S \subseteq \mathbb{Q}$ contain two points $x < y$, and choose an irrational
$r$ with $x < r < y$. Then $S \cap (-\infty, r)$ and $S \cap (r, \infty)$ are
disjoint, nonempty and open in $S$, and their union is $S$. $\blacksquare$
