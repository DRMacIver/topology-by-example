---
name: Cocountable coarsening at a point
arity: 1
lean: TopologyByExample.CocountableCoarsening {arg1}
notation: '\mathcal{C}({arg1})'
phrase: "the cocountable coarsening of {arg1}"
---
## Definition

For a nonempty space $X$, choose a point $p\in X$ and keep it fixed.
The **cocountable coarsening** $\mathcal{C}(X)$ has the same points as $X$.
An open set of $X$ remains open precisely when it misses $p$ or has
countable complement. These are all the open sets of $\mathcal{C}(X)$.
For the empty space put $\mathcal{C}(\varnothing)=\varnothing$.

A union containing $p$ contains a member containing $p$, so its complement
is countable. A finite intersection containing $p$ has complement a finite
union of countable sets. The empty set and the whole space satisfy the rule.

## Notes

For [compact](../properties/compact.md)
[metrizable](../properties/metrizable.md) $X$, the coarsening has
[dimension at most one](../theorems/cocountable-coarsening-dim-at-most-one.md).
It retains the [convergent sequences and their limits](../theorems/cocountable-coarsening-sequences.md),
the [homotopy groups](../theorems/cocountable-coarsening-homotopy-groups.md)
and the [singular homology](../theorems/cocountable-coarsening-homology.md).
These conclusions hold for every choice of $p$.
