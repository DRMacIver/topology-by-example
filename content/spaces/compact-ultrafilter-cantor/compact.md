---
value: true
status: lean
lean: TopologyByExample.CompactUltrafilterCantor.compactSpace
---
## Proof

The space $X$ is the union of $\{\infty\} \cup \mathbb{N}$ and $\iota(Y)$. The inclusion of the [compactified free ultrafilter topology on $\mathbb{N}$](../compact-ultrafilter-topology/index.md) into $X$ is continuous (any open $U \subseteq X$ containing $\infty$ omits only finitely many points of $\mathbb{N}$, so $U \cap \mathbb{N} \in \mathcal{F}$), making $\{\infty\} \cup \mathbb{N}$ compact. Every open set $V \in \tau$ is open in the product topology on $C \times C$ because at each $(x, y) \in V$ the witnessing open sets $A \ni x$, $B \ni y$, and $J \ni g(y)$ give $A \times (B \cap g^{-1}(J)) \subseteq V$; hence $(Y, \tau)$ is compact as a continuous image of the compact product $C \times C$. Because $\iota : (Y, \tau) \to X$ is continuous by condition 3, its image $\iota(Y)$ is compact. Therefore $X$ is compact as the union of two compact subsets. $\blacksquare$
