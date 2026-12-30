---
name: Large intersections of open sets in the good ultrafilter construction
kind: general
concerns: {properties: [countable-sets-closed, star-compact]}
status: lean
lean: TopologyByExample.StarUltrafilters.mk_inter
---
## Statement

Use the [good ultrafilter construction](compact-open-image-star-compact-weak-p.md)
with uncountable regular $\kappa$ and $\lambda=2^{2^\kappa}$.
Every nonempty intersection of at most $\lambda$ open sets in $X$
has cardinality $2^\lambda$. This includes $X$ itself.

## Proof

The set $A$ of atoms has size $\mu=2^\lambda$. Every point is
carried by the range of some function $\kappa\to A$. There are
$\mu^\kappa=\mu$ such functions. Each range carries at most
$2^{2^\kappa}=\lambda$ ultrafilters, since they are determined by
their traces on the range. Thus $|X|\le\mu$.

Take a point of the intersection and keep its compact coordinate
fixed. For each open set, keeping finitely many bits fixed suffices
to stay in it. The union of these finite sets uses at most $\lambda$
of the $\mu$ available coordinates. Choose a further $\lambda$ coordinates
outside this union. Each assignment of bits on these extra coordinates
can be combined with the fixed values. The
[column construction](independent-columns-membership.md) realizes
each such request at a principal ultrafilter. Distinct assignments
therefore give $\mu$ distinct points in the intersection. $\blacksquare$
