---
value: true
status: lean
lean: TopologyByExample.ClopenRefinement.sigmaClosedDiscrete
lean_proof: TopologyByExample.ClopenRefinement.sigmaClosedDiscrete TopologyByExample.OmegaOne
---
Put $D_n=\{x:|x|\le n\}$. Every point outside $D_n$ has an open
neighbourhood requiring the presence of $n+1$ distinct members of its
support. Thus $D_n$ is closed.

Each nonempty open set contains a [cylinder](results/finite-prescriptions.md).
Choose $n+1$ distinct triples outside its finite list of membership tests
and prescribe that they all belong to the support. The enlarged prescription
is realised, so the open set meets $X\setminus D_n$.
Hence $D_n$ is nowhere dense, and therefore [discrete](nodec.md).
The sets $D_n$ cover $X$ since every support is finite. $\blacksquare$

It follows that [every subset is a $G_\delta$](../../theorems/sigma-closed-discrete-all-subsets-gdelta.md).
