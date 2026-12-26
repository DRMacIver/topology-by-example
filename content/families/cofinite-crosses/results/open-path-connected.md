---
name: Paths inside open sets
order: 11
when: [large-columns, large-rows]
status: lean
lean: TopologyByExample.CofiniteCross.open_pathConnected
---
## Statement

If both $A$ and $B$ have cardinality at least $\mathfrak c$, every
nonempty open subset of $G(A,B)$ is path connected.

## Proof

Let $p,q$ lie in the given open set. Its traces on their two rows are
cofinite, so some column meets both traces. The two row sections and
the section on this column are [path connected](../../cofinite-topology/values/locally-injectively-path-connected.md)
since each is a nonempty open subset of a cofinite space of size at
least $\mathfrak c$. Travel along the first row to the common column,
then along the column to the second row and finally along that row
to $q$. $\blacksquare$
