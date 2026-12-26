---
name: Local path connectedness
order: 15
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.locallyPathConnected_iff
---
## Statement

Suppose compact residuals are closed. Then $E$ is locally path
connected if and only if $Z$ is locally path connected.

## Proof

*From $Z$ to $E$.* For a locally path connected $Z$, use the
[neighbourhoods](neighbourhoods.md) $W_y\cap\pi^{-1}V$ with $V$ open
and path connected. They [are path connected](paths.md) because
they project onto $V$.

*From $E$ to $Z$.* The
[continuous](kernel.md) [open](open-projection.md) surjection $\pi$
sends a basis of path connected open sets to one of $Z$. $\blacksquare$
