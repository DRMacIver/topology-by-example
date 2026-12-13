---
value: false
status: lean
lean: TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_secondCategory
---
## Proof

Because $H$ is perfectly normal, the open set $O$ of ordinary points of $H$ is a countable union $O = \bigcup_{k \in \mathbb{N}} K_k$ of closed subsets of $H$. The bridge tree is covered by the closed sets $S$, $\{a_n : n \in \mathbb{N}\}$, and the sets $B_k$ of children whose ordinary coordinate lies in $K_k$, which are closed because their preimage in each bridge is either $K_k$ or $K_k \cup \{e\}$. Given any nonempty open set $U$ and $x \in U$, the preimage of $U$ in the bridge at $x$ is an open neighbourhood of $e$; intersecting it with the open complement of any closed set $K \subseteq O$ still contains $(p, n)$ for ultrafilter-many $n$, yielding a child of $x$ in $U$ outside $S$, $\{a_n : n \in \mathbb{N}\}$, and $B_k$. Hence each piece of the countable closed cover has empty interior, so the space is meagre in itself. $\blacksquare$
