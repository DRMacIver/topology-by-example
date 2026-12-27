---
name: 'Compact sets of coordinate characters'
order: 2
status: lean
lean: TopologyByExample.Leptin.rowSigns_compact
---
## Statement

Let $\widehat Y$ be the group of continuous homomorphisms
$\chi:Y\to\mathbb T$, with the compact-open topology.
For each row $j$ the coordinate signs
$$
s_{ji}(x)=(-1)^{\mathbf1_{\{i\in x_j\}}}\qquad(i\in I)
$$
together with the trivial character form a compact set in $\widehat Y$.

## Proof

These signs are characters by the [group law](../values/group.md),
and are continuous since testing a single cell suffices. For a compact
$K\subseteq Y$ the projection to row $j$ is compact in $H_I$, hence
finite by the [P-space property](p-space.md) for one row.
Only finitely many columns occur in the union of these finite supports.
All other signs in row $j$ are identically one on $K$. Thus every
neighbourhood of the trivial character contains all but finitely many
of the row signs, proving compactness. $\blacksquare$
