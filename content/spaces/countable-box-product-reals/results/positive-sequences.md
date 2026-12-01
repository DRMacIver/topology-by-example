---
name: Positive sequences are not a countable union of closed sets
status: lean
lean: TopologyByExample.BoxRealPower.positive_not_countable_closed_union
references:
  - {source: van-douwen-1975-box-products, locator: "Section 2, p. 128", note: "Finite-prefix diagonal method adapted to real coordinates."}
---
## Statement

The set $P=\{x:\forall n,\ x(n)>0\}$ is not a countable union of closed subsets of the box product.

## Proof

Suppose $P=\bigcup_n F_n$, with every $F_n$ closed. Begin with the zero sequence inside the box $(-1,1)^{\mathbb N}$. At stage $n$, the current point has zero coordinates from $n$ onward and lies in the interior box of a product of bounded closed intervals. Change coordinate $n$ to a sufficiently small positive value, keeping the point in that open box. The point still has a zero tail, so it lies outside $F_n$.

Choose a new product of bounded closed intervals whose interior contains this point and whose closed box lies inside the preceding open box, outside $F_n$, and inside $\{x:x(n)>0\}$. Repeat. In the ordinary product topology these boxes are nested nonempty compact closed sets, so their intersection contains a point $x$. For every $n$, it satisfies $x(n)>0$ and $x\notin F_n$, contradicting the proposed union.
