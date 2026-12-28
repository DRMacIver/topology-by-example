---
name: Nowhere dense covers from strong star selections
kind: general
concerns:
  properties: [submaximal, strongly-star-compact, strongly-star-lindelof]
status: lean
lean: TopologyByExample.SubmaximalSpace.open_subset_covered_by_nowhere_dense
---
## Statement

Let $X$ be a [submaximal](../properties/submaximal.md) space that is
[strongly star-compact](../properties/strongly-star-compact.md) or
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md).
Every nonempty open set containing no isolated points contains a
nonempty open set covered by finitely or countably many nowhere
dense sets, respectively.

## Proof

Inside the given open set take a nonempty open set $V$ of least
cardinality $\kappa$. Since the points of $V$ are
[closed](submaximal-implies-t-half.md), $\kappa$ must be infinite.
Every subset of $V$ of smaller cardinality has empty interior by
minimality, hence is closed by submaximality and so nowhere dense.

Choose an injection $f\colon V\to V$ whose image is
[closed and discrete in $X$](submaximal-discrete-subset-same-size.md).
Well-order $V$ in the order type of the initial ordinal of cardinality
$\kappa$. For $i\in V$ the set
$$
W_i=\{x\in V:f(i)\le x\}
$$
is an open neighbourhood of $f(i)$, since the deleted initial segment
is closed. There is a [finite or countable set of points](point-star-neighbourhoods-of-closed-discrete-sets.md)
meeting every $W_i$. Discard any points outside $V$.

Each remaining point $a$ belongs to $W_i$ precisely for the indices
$i$ with $f(i)\le a$. These indices form a set of size less than
$\kappa$ by injectivity, so a nowhere dense set. Together these
sets of indices cover $V$. $\blacksquare$
