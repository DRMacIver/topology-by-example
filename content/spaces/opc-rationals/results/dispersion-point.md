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

*$X^*$ is connected.* Since
[every compact subset of $\mathbb{Q}$ has empty interior](../../rationals/results/compact-sets-have-empty-interior.md),
the only compact open subset of $\mathbb{Q}$ is the empty set, so $X^*$ is connected by the
theorem that
[a one-point compactification is connected iff the space has no nonempty compact clopen subset](../../../theorems/one-point-compactification-connected-criterion.md).

*Connected subsets of $\mathbb{Q}$ have at most one point.* The set
$X^* \setminus \{\infty\}$ is $\mathbb{Q}$ with its usual topology. Let
$S \subseteq \mathbb{Q}$ contain two points $x < y$, and choose an irrational
$r$ with $x < r < y$. Then $S \cap (-\infty, r)$ and $S \cap (r, \infty)$ are
disjoint, nonempty and open in $S$, and their union is $S$. $\blacksquare$
