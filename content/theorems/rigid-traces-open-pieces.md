---
name: 'Dense clopen trace refinements share an open piece exactly when the symmetric difference is not dense'
kind: general
concerns:
  properties: [rigid, extremally-disconnected, countable-pi-weight]
status: lean
lean: TopologyByExample.RigidTraces.criterion_pair
---
## Statement

Fix the ultrafilters $p_x$ of the
[rigidity theorem](rigid-clopen-traces.md) on ordinary Baire space $P$.
Let $S,T$ be dense subsets of $P$, each with its clopen trace topology,
whose basic open sets are $\{x\in S:U\in p_x\}$ and
$\{x\in T:U\in p_x\}$ for $U$ open in $P$. These two spaces have
homeomorphic nonempty open subspaces exactly when
$S\mathbin{\triangle}T$ is **not** dense in $P$.

## Proof

Suppose $h:O\to V$ is a homeomorphism of nonempty open pieces.
The [rigidity theorem](rigid-clopen-traces.md) forces $h$ to fix
each branch, so $O$ and $V$ consist of the same branches.

At some $x\in O$, take ordinary open sets $U,W\in p_x$ with
$\{z\in S:U\in p_z\}\subseteq O$ and $\{z\in T:W\in p_z\}\subseteq V$.
The open set $U\cap W$ is nonempty since it belongs to $p_x$. As $p_z$
converges to $z$, each point $z$ of $S$ in $U\cap W$ satisfies
$U\in p_z$, so it lies in $O$ and hence in $T$. The same
argument in reverse shows that the sets agree there.

Conversely, if the symmetric difference misses a nonempty ordinary
open set, choose a cylinder $C$ inside that set. Then
$C\cap S=C\cap T$ is nonempty by density and clopen in both
refinements. The two induced topologies agree because both are
defined by the same ultrafilters $p_z$. $\blacksquare$

The pieces found in the converse are clopen, so two such refinements
with homeomorphic nonempty open subspaces also have homeomorphic
nonempty clopen subspaces.
