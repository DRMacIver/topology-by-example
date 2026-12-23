---
name: Adding a compact summand to a connected homogeneous noncompact space prevents orderability
kind: transfer
operator: sum
conditions:
- arg2.nonempty
clauses:
- - ~arg1.connected
  - ~arg1.homogeneous
  - ~arg2.compact
  - ~result.linearly-orderable
  - arg1.compact
exchange: true
status: lean
lean: TopologyByExample.PolishSpaces.homogeneousSumCompact_not_linearlyOrderable
lean_proof: fun hc hh hk ho ↦ Classical.byContradiction fun hn ↦ by let _ := hc; let _ := hh; let _ := hk; exact TopologyByExample.PolishSpaces.homogeneousSumCompact_not_linearlyOrderable hn ho
---
## Statement

Let $X$ be [connected](../properties/connected.md), [homogeneous](../properties/homogeneous.md)
and noncompact, and let $K$ be nonempty and [compact](../properties/compact.md).
Then $X \sqcup K$ is not [linearly orderable](../properties/linearly-orderable.md).

The same holds with the two summands exchanged.

## Proof

Suppose a linear order induces the topology of the sum. Connectedness makes $X$
order-convex, so the restricted order induces its topology. Since $X$ has more
than one point, it contains three points $a<b<c$ by connectedness.
Removing $b$ separates $X$ into two nonempty open rays. Removing a greatest
point $t$, on the other hand, would leave a connected space. Indeed, any two
remaining points lie in a connected initial segment ending at their maximum $d$,
the image of $X$ under the continuous map $x \mapsto \min(x,d)$.
Homogeneity therefore rules out a greatest point, and likewise a least point.

Fix $x \in X$. Reversing the order if necessary, some point of $K$ lies above $x$.
By compactness the points of $K$ at or above $x$ have a least element $p$.
Order-convexity puts all of $X$ below $p$. Every upper bound of $X$ lies in $K$
because $X$ has no greatest point. Thus $p$ is the supremum of $X$ and belongs
to its closure, contradicting the closedness of $X$.

Exchanging the two summands changes the sum only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
