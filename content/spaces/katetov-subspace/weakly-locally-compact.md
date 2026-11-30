---
value: false
status: lean
lean: TopologyByExample.KatetovSubspace.not_weaklyLocallyCompactSpace_hyperfilter
---
We show that the point $p = p_{\sqrt{2}}$ has no compact neighbourhood in $X$. Suppose $K$ is
one. Then $K$ contains $\widehat{A} \cap X$ for some $A \in p$. The set $B = A \cap E_{\sqrt{2}}$
belongs to $p$, so it is infinite, since
[$p$ is free](results/free-points.md). Split $B$ into two disjoint infinite sets; one of them,
$C$, does not belong to $p$. By Zorn's lemma, $C$ and the subsets of $\mathbb{N}$ with finite
complement lie in an ultrafilter $G$, which is free.

The set $K$ is compact in $\beta\mathbb{N}$, which is Hausdorff, so it is closed there. It
contains $\hat{k}$ for every $k \in C$, since $k \in A$. And $G$ lies in the closure of
$\{\hat{k} : k \in C\}$ in $\beta\mathbb{N}$: a basic neighbourhood $\widehat{A'}$ of $G$ has
$A' \cap C \in G$, which is nonempty, and contains $\hat{k}$ for $k \in A' \cap C$. So
$G \in K \subseteq X$.

But $G$ is not principal, since it is free, so $G = p_t$ for some irrational $t$. It contains
$E_{\sqrt{2}} \supseteq C$, so $t = \sqrt{2}$, since
[$E_{\sqrt{2}} \in p_t$ only for $t = \sqrt{2}$](results/almost-disjoint-points.md). Then
$C \in G = p$, a contradiction. $\blacksquare$
