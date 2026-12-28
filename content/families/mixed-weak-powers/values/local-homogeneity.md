---
property: strongly-locally-homogeneous
value: false
status: lean
lean: TopologyByExample.WeakProduct.Switch.not_strongly_locally_homogeneous
---
Choose distinct tuples $x,y$ differing only in the value at one active
coordinate, so they belong to the same [component](../results/components.md).
For any open neighbourhood $U$ of $x$ missing $y$, a homeomorphism
fixing the complement of $U$ fixes $y$ and hence preserves that
component. But $U$ contains points of other components, by changing
activity at an untested coordinate in a basic neighbourhood of $x$
inside $U$. Thus such homeomorphisms cannot act transitively on $U$. $\blacksquare$
