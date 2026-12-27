---
name: 'A rational factor'
order: 7
status: lean
lean: TopologyByExample.RankedSupports.Mixed.rational_factor
---
## Statement

There is a nonempty Hausdorff space $Z$ such that
$Y_k\cong\mathbb Q\times Z$.

## Proof

Work in one factor. Fix a leaf $e$ of rank zero. For each natural
number $n$ let $t_n$ have rank one and a single child $e$ at
index $n$. These labels form a countably infinite set $T$, and all
give the same point. A sparse set meeting $T$ has bound greater
than one, so sparsity at $t_0$ makes its intersection with $T$
finite. Each admitted support therefore meets $T$ in a finite set.

We can replace this intersection by any finite subset of $T$.
Deleting labels always preserves admission. For the ideal use
[finite unions](ideal.md). Under the original rule, if the old
root has rank greater than one, its rank still works after finitely
many additions. At lower ranks the old support was finite.
Indeed, the children of a root of rank one all give the empty
support and sparsity at $e$ applies. In that case the modified
support is [finite](sizes.md) and can use a higher root.

Restriction to $T$ and erasure on $T$ now split the factor into
the finite subsets of $T$ in $2^T$ and the subspace with empty
trace on $T$. The inverse simply joins the two supports, so both
maps are continuous coordinatewise. The first factor is countable,
metrizable and has no isolated points, since any finite test leaves
some label of $T$ free. By the characterisation of the rational
line it is homeomorphic to $\mathbb Q$. Keep the other factors
unchanged. $\blacksquare$
