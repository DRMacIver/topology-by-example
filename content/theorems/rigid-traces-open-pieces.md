---
name: 'An ordinary test for common open pieces'
kind: general
concerns:
  properties: [rigid, extremally-disconnected, countable-pi-weight]
status: lean
lean: TopologyByExample.RigidTraces.criterion_pair
---
## Statement

Let $S,T$ be dense subsets of ordinary Baire space $P$.
Give them the [rigid clopen trace refinements](rigid-clopen-traces.md)
using the same ultrafilters. They have homeomorphic nonempty open
subspaces exactly when $S\mathbin{\triangle}T$ is **not** dense in $P$.
When this occurs they even have homeomorphic nonempty clopen subspaces.

## Proof

Suppose $h:O\to V$ is a homeomorphism of nonempty open pieces.
The [rigidity theorem](rigid-clopen-traces.md) forces $h$ to fix
each branch, so $O$ and $V$ consist of the same branches.

At some $x\in O$, take ordinary open tests $U,W$ accepted by $p_x$
whose traces on $S,T$ lie inside $O,V$, respectively. The open set
$U\cap W$ is nonempty since both tests belong to $p_x$. Each point
of $S$ in this intersection lies in $O$ and hence in $T$. The same
argument in reverse shows that the sets agree there.

Conversely, if the symmetric difference misses a nonempty ordinary
open set, choose a cylinder $C$ inside that set. Then
$C\cap S=C\cap T$ is nonempty by density and clopen in both
refinements. The induced topologies agree because the trace tests
at each shared point are identical. $\blacksquare$
