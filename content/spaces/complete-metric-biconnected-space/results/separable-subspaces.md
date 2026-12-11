---
name: Every separable subspace is totally disconnected
status: lean
lean: TopologyByExample.Conj5Complete.isTotallyDisconnected_of_isSeparable
order: 1
references:
  - {source: banakh-vovk-wojcik-2009, locator: "Corollary 19", note: "a complete connected metric space whose separable subspaces are zero-dimensional"}
---
## Statement

Every separable subspace of $X$ is totally disconnected.

## Proof

Let $A\subseteq X$ be separable. The interiors of distinct attached pieces
are disjoint open sets, so $A$ meets only countably many of them. Its image
under the coordinate map $\pi:X\to M$ therefore lies in the countable core
together with countably many compact Cantor sets. This is a sigma-compact
subspace $H$ of the metrizable biconnected carrier $M$.

Every sigma-compact subspace of a metrizable biconnected space is totally
disconnected. Indeed, a connected component of such a subspace is closed
there and hence sigma-compact; its inherited biconnectedness and metrizability
force it to have at most one point by the theorem that
[sigma-compact normal Hausdorff biconnected spaces have at most one point](../../../theorems/sigma-compact-t2-normal-biconnected-implies-subsingleton.md).

If $B\subseteq A$ is connected, then $\pi(B)$ is a connected subset of $H$
and has at most one point. Thus $B$ lies in a single fibre of $\pi$.
The fibres are totally disconnected: over core points they are singletons,
and off the core a connected subset lies in one of the totally disconnected
pieces. Hence $B$ has at most one point. $\blacksquare$
