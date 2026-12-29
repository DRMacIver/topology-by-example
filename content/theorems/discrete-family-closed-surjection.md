---
name: Indexing a discrete family by a locally constant map
kind: general
concerns: {properties: [collectionwise-normal, strongly-star-compact, strongly-star-lindelof]}
status: lean
lean: TopologyByExample.IsDiscreteFamily.closed_onto
---
## Statement

If $(F_i)_{i\in I}$ is a [discrete family](../properties/collectionwise-normal.md)
of nonempty closed sets in $X$, there is a locally constant surjection
from a closed subspace of $X$ onto $I$.

## Proof

The union $Z=\bigcup_i F_i$ is closed since the family is locally finite.
Send each point $x\in Z$ to the unique $i$ with $x\in F_i$. Indeed, a
neighbourhood of $x$ meeting at most one member of the family meets
$Z$ only in $F_i$. This also proves local constancy. Each $F_i$ is
nonempty, so the map is onto. $\blacksquare$
