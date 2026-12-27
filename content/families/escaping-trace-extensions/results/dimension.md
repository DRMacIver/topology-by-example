---
name: 'Countable dimension'
order: 45
status: lean
lean: TopologyByExample.EscapingTraces.Data.dimension_iff
---
## Statement

The extension $Y$ is [countable-dimensional](../../../properties/countable-dimensional.md)
if and only if $X$ is countable-dimensional.

## Proof

*From $X$ to $Y$.* To a countable cover of $X$ by zero-dimensional
subspaces add the integers and the set of all $z_i$. These are
discrete subspaces, the latter because each tail contains only
one $z_i$.

*From $Y$ to $X$.* Intersect each member of a countable
zero-dimensional cover with $X$. Zero-dimensionality passes to
subspaces by restricting a clopen base. $\blacksquare$
