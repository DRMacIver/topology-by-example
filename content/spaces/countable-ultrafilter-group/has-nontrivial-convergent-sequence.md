---
value: false
status: lean
lean: TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
---
Suppose for a contradiction that $(g_n)$ is an injective sequence in $G$ converging to $x \in G$. Translating by $x^{-1}$, the sequence $f_n = x^{-1} g_n$ is injective and converges to $1$. By injectivity, $f_n \ne 1$ for all sufficiently large $n$. Define $m : \mathbb{N} \to \mathbb{N}$ by letting $m(n)$ be the maximum element of $\operatorname{supp}(f_n)$ (and $0$ when $f_n = 1$).

For every $A \in \mathcal{U}$, since $f_n \to 1$ and $H_A$ is a neighbourhood of $1$, we have $f_n \in H_A$ and $f_n \ne 1$ for all sufficiently large $n$; hence $m(n) \in \operatorname{supp}(f_n) \subseteq A$ eventually. Thus the pushforward of the cofinite filter along $m$ is contained in $\mathcal{U}$. Because $\mathcal{U}$ is an ultrafilter, this pushforward equals $\mathcal{U}$, which would make $\mathcal{U}$ countably generated.

However, no free ultrafilter on $\mathbb{N}$ is countably generated. Indeed, if $(U_k)$ were a decreasing countable basis for $\mathcal{U}$, each $U_k$ would be infinite, allowing us to pick a strictly increasing sequence $a_k \in U_k$. Putting $B = \{a_{2k} : k \in \mathbb{N}\}$, every $U_k$ meets both $B$ (at $a_{2k}$) and $\mathbb{N} \setminus B$ (at $a_{2k+1}$, by injectivity of $a$), so neither $B$ nor its complement belongs to $\mathcal{U}$, a contradiction. $\blacksquare$
