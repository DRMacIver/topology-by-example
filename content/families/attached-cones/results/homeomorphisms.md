---
name: The number of homeomorphisms
order: 8
when: [nonempty]
status: lean
lean: TopologyByExample.AttachedCone.homeomorphisms
---
## Statement

If $X$ is nonempty then $A(X)$ has exactly $2^{|A(X)|}$ autohomeomorphisms.

## Proof

For each subset $S$ of $C_u(X)$ reflect the lines at the points
of $S$ and leave the other lines fixed. This involution is
continuous on the zero section and on each line, hence continuous.
The images of the points of height one determine $S$.

The cone and the [whole space](cardinality.md) have the same infinite
cardinality $\kappa=\max(|X|,\mathfrak c)$. Thus there are at least
$2^\kappa$ homeomorphisms. There are only $\kappa^\kappa=2^\kappa$
selfmaps altogether. $\blacksquare$
