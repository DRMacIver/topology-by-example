---
name: Cardinal functions equal to the continuum
status: lean
lean: TopologyByExample.ColourGraph.cardinal_invariants
order: 130
---
## Statement

The cellularity, density, network weight, extent, spread,
Lindelöf degree, hereditary density and hereditary Lindelöf
degree are all $\mathfrak c$.

## Proof

The [partition argument](large-discrete.md) gives a family of
$\mathfrak c$ disjoint nonempty open sets and a closed discrete
set of that same size. The open sets bound the cellularity and
hence the density and network weight from below. The closed
discrete set has density and Lindelöf degree $\mathfrak c$.
It also forces the ambient Lindelöf degree to be at least
$\mathfrak c$ by closedness, and the extent and spread to be
at least $\mathfrak c$. The [size of the graph](../cardinality-c.md)
bounds all eight functions from above. $\blacksquare$
