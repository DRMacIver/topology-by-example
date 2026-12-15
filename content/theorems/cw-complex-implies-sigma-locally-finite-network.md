---
name: 'CW-complexes have $\sigma$-locally finite networks'
kind: implication
hypotheses: [cw-complex]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.CWComplexes.sigmaLocallyFiniteNetwork
---
## Statement

Every [CW-complex](../properties/cw-complex.md) has a
[$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

In each open cell choose a countable network of compact sets,
using closed balls with rational centres and positive rational radii
contained in the open unit ball in cell coordinates. In dimension zero
take the singleton. List these sets in each cell, repeating as needed.
For every $n$ take the family of $n$th sets over all cells.

Each union of members of this family is closed. Indeed, a closed cell
meets only finitely many open cells by closure finiteness, so it meets
only finitely many of the selected compact sets. Each of these is closed
by Hausdorffness. Thus the union meets every closed cell in a closed
set, and the weak topology gives closedness.

At any point remove the union of all members missing that point. This
leaves an open neighbourhood meeting at most one member, since distinct
members lie in disjoint cells. Hence each family is locally finite.
Together the families form a network by restricting open neighbourhoods
to the cell containing the given point. $\blacksquare$
