---
name: Global cocountable coarsening
arity: 1
lean: TopologyByExample.CocountableOpens {arg1}
notation: '\mathcal G({arg1})'
phrase: the global cocountable coarsening of {arg1}
---
## Definition

The **global cocountable coarsening** $\mathcal G(X)$ has the same
points as $X$. Its open sets are the empty set and the open sets of
$X$ with countable complement. A nonempty union contains a nonempty
member, and the complement of a finite intersection of nonempty
members is a finite union of countable sets. These observations
give the topology axioms.

## Notes

[Compactness](../theorems/global-cocountable-coarsening-compact.md)
and the [$T_1$ axiom](../theorems/global-cocountable-coarsening-t1.md)
pass to $\mathcal G(X)$. For nonempty $X$ it is
[ω-Rothberger](../theorems/global-cocountable-coarsening-selection.md).
For uncountable $X$ it is
[hyperconnected](../theorems/global-cocountable-coarsening-hyperconnected.md).

When $X$ is sequential with unique sequential limits,
$\mathcal G(X)$ retains all
[convergent sequences and their limits](../theorems/global-cocountable-coarsening-sequences.md)
and has the same [homeomorphisms](../theorems/global-cocountable-coarsening-homeomorphisms.md).
The [fixed-point property](../theorems/global-cocountable-coarsening-fixed-points.md)
passes from $X$ to $\mathcal G(X)$.

For instance, [the coarsened circle](../spaces/global-cocountable-circle/index.md)
retains Euler characteristic zero. In
[the coarsened product of the circle and three-sphere](../spaces/global-cocountable-sphere-product/index.md),
strong local homogeneity coexists with strong zero-dimensionality
and nontrivial homotopy groups.
