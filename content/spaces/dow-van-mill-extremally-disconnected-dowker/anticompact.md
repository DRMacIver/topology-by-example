---
value: true
status: lean
lean: TopologyByExample.OpenProblemSpacesMainClosures.dowVanMillEDDowker_anticompact
---
Let $K$ be a compact subset of the space $X$. The remainder $X \setminus D$ (where $D$ is the open set of principal ultrafilters) is a closed subspace homeomorphic to Rudin's Dowker space $R$, which is a Hausdorff P-space. In any Hausdorff P-space every countable subset is closed, so every compact subset is finite; hence $K \cap (X \setminus D)$ is finite. If $K$ were infinite, $K \cap D$ would contain an infinite sequence $(d_n)_{n \in \mathbb{N}}$ of distinct elements. Partitioning $\mathbb{N}$ into infinitely many infinite sets $A_k$ and choosing a nonprincipal ultrafilter $u_k$ on $\mathbb{N}$ concentrating on $A_k$ yields infinitely many distinct nonprincipal ultrafilters $v_k = d_*(u_k)$ in the closure of $K$ in $\beta D$. Since $K$ is compact in the Hausdorff space $\beta D$, $K$ is closed in $\beta D$, so every $v_k$ lies in $K \cap (X \setminus D)$, contradicting its finiteness. Hence $K$ is finite, and the space is [anticompact](../../properties/anticompact.md). $\blacksquare$
