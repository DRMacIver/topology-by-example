---
name: 'High crossings give inseparable sides after splitting'
order: 28
status: lean
lean: TopologyByExample.MooreGraphs.Data.Crossings.split_sides
---
## Statement

If $\aleph_0\le\kappa<|V|$ and there are high crossings
above $\kappa$, then the [split graph](splitting.md) has two
inseparable sides.

## Proof

Use the left and right copies of $V$. Suppose there are
disjoint stars across sets meeting the respective copies
in more than $\kappa$ labels. In each copy a single threshold
occurs on more than $\kappa$ of the chosen labels.
For their projections to $V$, take a high crossing from
left to right at the larger threshold. The corresponding
edge in the split graph belongs to both selected stars. $\blacksquare$
