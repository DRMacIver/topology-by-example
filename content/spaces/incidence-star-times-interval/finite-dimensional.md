---
value: true
status: lean
lean: TopologyByExample.IncidenceStar.interval_finiteDimensional
---
## Proof

Let $(U_i)_{i<m}$ be a finite open cover. For each vertex $v$, restrict
the cover to $\{v\}\times I$ and shrink it there to an open cover
$(W_{vi})_{i<m}$ of $I$ of multiplicity at most two. This is possible
since the interval has [dimension at most one](../../theorems/go-space-implies-dim-at-most-one.md).

Write $S_v$ for the smallest open neighbourhood of $v$ in the
[incidence space](../incidence-star/index.md). Replace $U_i$ by
$$
\bigcup_v S_v\times W_{vi}.
$$
This is an open subset of $U_i$, since any horizontal section
containing a vertex contains its star. These sets cover the product.
Each point belongs to at most four of them, since at most two stars
contain its first coordinate. Thus the dimension is at most three.
$\blacksquare$
