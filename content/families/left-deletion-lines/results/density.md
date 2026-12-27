---
name: 'Dense subsets of the two lines'
order: 2
status: lean
lean: TopologyByExample.LeftDeletion.Line.dense_iff
---
## Statement

A set is dense in $X_{\mathcal I}$ if and only if it is dense in
the ordinary real line.

## Proof

*Ordinary density gives density in the refinement.* Each nonempty
open set of $X_{\mathcal I}$ contains an ordinary open interval by
the [right-hand neighbourhood condition](neighbourhoods.md).

*Density in the refinement gives ordinary density.* Every ordinary
open set is open in $X_{\mathcal I}$, using the empty deletion. $\blacksquare$
