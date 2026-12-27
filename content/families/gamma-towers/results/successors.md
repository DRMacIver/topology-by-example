---
name: 'The open $\Psi$-subspace of successors'
order: 7
status: lean
lean: TopologyByExample.GammaTowers.Chain.psi_embedding
---
## Statement

The [successor subspace](../index.md) of $X(C)$ is open and
homeomorphic to the [$\Psi$-space](../../psi-spaces/index.md)
of the increments $E_i$.

## Proof

Each $E_i$ is infinite. If $i<j$ then $E_i$ is almost
contained in $C_j$, which misses $E_j$, so the increments
are pairwise almost disjoint.

Keep the integers fixed and send the tip indexed by $i$
to $i+1$. The latter has basic neighbourhoods
$$
 \{i+1\}\cup\{n\in E_i:n\ge k\}
$$
from $(i,i+1]$. These are precisely the images of a local base
at the tip. Since the integers are isolated, the map is an open
embedding with the indicated range. $\blacksquare$
