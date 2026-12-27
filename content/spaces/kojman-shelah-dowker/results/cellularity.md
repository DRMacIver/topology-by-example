---
name: Disjoint open sets
status: lean
lean: TopologyByExample.KojmanShelah.cellularity_eq
---
## Statement

The cellularity of $X$ is $\aleph_{\omega+1}$.

## Proof

For any $\alpha<\lambda$ choose $x$ of rank $\beta>\alpha$ by
[cofinality of the realized ranks](cardinality.md). For all but finitely
many $k\in S$ put $a(k)=f_\alpha(k)<x(k)$ and take $a(k)=0$ elsewhere.
Every point of $(a,x]$ has rank in $(\alpha,\beta]$, by strict increase
of the scale modulo finite sets. Recursively form $\lambda$ such boxes,
taking $\alpha$ at least the supremum of the earlier upper ranks each
time. This is possible by regularity. The boxes are nonempty and pairwise
disjoint, and the [cardinality](cardinality.md) bounds the size of any
such family. $\blacksquare$
