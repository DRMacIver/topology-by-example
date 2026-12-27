---
name: A local test for complete Baireness
kind: general
concerns: {properties: [completely-baire]}
status: lean
lean: TopologyByExample.CompletelyBaire.of_open_cover
---
## Statement

If $X$ has a cover by [completely Baire](../properties/completely-baire.md) open subspaces,
then $X$ is completely Baire.

## Proof

Each closed $F\subseteq X$ is covered by the traces of these
open subspaces. Each trace is closed in its corresponding subspace,
so is Baire. Given a sequence of dense open sets in $F$, each set
restricts to a dense open set in every trace since the trace is open
in $F$. Their intersection is dense in every trace and hence in $F$. $\blacksquare$
