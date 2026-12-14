---
value: false
status: lean
lean: TopologyByExample.ListDispersion.not_countablyParacompactSpace
---
## Proof

For $n \in \mathbb{N}$ let $U_n$ be the union of $\{x : \sigma(x) \neq p\}$ and the set of points $x \neq p$ whose code begins with $n$. These countably many open sets cover $X$ (the point $p$ lies in the first part, since $\sigma(p) = e$). Suppose $\mathcal{V}$ were a locally finite open refinement covering $X$. For each $V \in \mathcal{V}$ choose $k(V)$ with $V \subseteq U_{k(V)}$, and let $A$ be a neighbourhood of $p$ meeting only finitely many members of $\mathcal{V}$. Choose $n$ different from $k(V)$ for every $V \in \mathcal{V}$ meeting $A$. The one-word list $x = [[n]]$ satisfies $\sigma(x) = p$ and its code begins with $n$. Let $V \in \mathcal{V}$ contain $x$; since $x \in U_{k(V)}$ and $\sigma(x) = p$, the code of $x$ begins with $k(V)$, so $k(V) = n$. On the other hand $V$ is open and contains a point of $\sigma^{-1}(p)$, so its closure contains $p$ and $V$ meets $A$. This contradicts the choice of $n$. $\blacksquare$
