---
value: false
status: lean
lean: TopologyByExample.CompactParacompactProfiles.ultrafilterAttachmentPuncturedFanPoint_not_paracompactSpace
---
## Proof

Let $\mathcal{U}$ be the free ultrafilter on $\mathbb{N}$ used in the cap topology. Since the sets of even and odd natural numbers are complementary and infinite, one of them — call it $B$ — satisfies $\mathbb{N} \setminus B \in \mathcal{U}$. For each $b \in B$, the set
$$W_b = X \setminus \{\mathrm{nat}(n) : n \in B \setminus \{b\}\}$$
is open because its trace on the punctured fan summand is the whole summand and its trace on $\mathbb{N}$ contains $\mathbb{N} \setminus B \in \mathcal{U}$. The family $\{W_b : b \in B\}$ covers $X$, and $\mathrm{nat}(b)$ belongs only to $W_b$ among the members of this cover.

Suppose $\mathcal{V}$ were a locally finite open refinement of $\{W_b : b \in B\}$. For each $b \in B$, choose $V_b \in \mathcal{V}$ with $\mathrm{nat}(b) \in V_b$. Since $V_b$ refines some $W_{b'}$ containing $\mathrm{nat}(b)$, we must have $b' = b$, so $V_b \subseteq W_b$; in particular the sets $V_b$ ($b \in B$) are pairwise distinct. Yet every open neighbourhood $O$ of $\mathrm{nat}(0)$ has $\mathrm{nat}^{-1}(O) \in \mathcal{U}$, and similarly $\mathrm{nat}^{-1}(V_b) \in \mathcal{U}$, so $O \cap V_b$ is nonempty for every $b \in B$. Because $B$ is infinite, no neighbourhood of $\mathrm{nat}(0)$ meets only finitely many members of $\mathcal{V}$, contradicting local finiteness. $\blacksquare$
