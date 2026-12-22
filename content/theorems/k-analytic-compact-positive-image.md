---
name: Compact subsets of K-analytic spaces with large images
kind: general
status: lean
lean: TopologyByExample.CompactlyAnalytic.exists_isCompact_volume_image_ne_zero
---
## Statement

Let $X$ be a [K-analytic](../properties/k-analytic.md) space and let $\varphi:X\to\mathbb R$ be continuous. If $\varphi(X)$ has
positive Lebesgue outer measure, then $\varphi(C)$ has positive measure for some compact set $C\subseteq X$.

## Proof

Write $\mu$ for Lebesgue outer measure, and let $(K_f)$ be a family of compact sets as in the definition of K-analytic. For a
finite sequence $m_0,\dots,m_{k-1}$ of natural numbers put
$$
A(m_0,\dots,m_{k-1})=\varphi\Bigl(\bigcup\{K_f:f(i)\le m_i\text{ for all }i<k\}\Bigr).
$$
The empty sequence gives $\varphi(X)$. Choose $c$ with $0<c<\mu(\varphi(X))$. For fixed $m_0,\dots,m_{k-1}$ the sets
$A(m_0,\dots,m_{k-1},m)$ increase with $m$, and their union is $A(m_0,\dots,m_{k-1})$. Outer measure is continuous along increasing
sequences of arbitrary sets. So we can choose $m_0,m_1,\dots$ in turn with $\mu(A(m_0,\dots,m_{k-1}))>c$ for every $k$.

The set $P$ of all $f$ with $f(i)\le m_i$ for every $i$ is a product of finite sets, so it is compact. Put
$C=\bigcup_{f\in P}K_f$. To see that $C$ is compact, take an open cover of it. For each $f\in P$ finitely many members cover $K_f$, and
these also cover $K_g$ for all $g$ near $f$. Finitely many such neighbourhoods cover $P$.

Let $V$ be an open set containing $\varphi(C)$. The set $W$ of all $f$ with $K_f\subseteq\varphi^{-1}(V)$ is open and contains $P$. We
claim that for some $k$ it contains every $f$ with $f(i)\le m_i$ for all $i<k$. Otherwise choose for each $k$ such an $f_k$ outside
$W$. The sequences $i\mapsto\min(f_k(i),m_i)$ lie in $P$, and a subsequence of them converges to some $p\in P$. Each coordinate of
$f_k$ agrees with that of its truncation once $k$ is large, so the same subsequence of $(f_k)$ converges to $p\in W$. This
contradicts the openness of $W$.

For this $k$ we have $A(m_0,\dots,m_{k-1})\subseteq V$, so $\mu(V)>c$. This holds for every open $V\supseteq\varphi(C)$, and
the outer measure of a set is the infimum of the measures of the open sets containing it. Hence $\mu(\varphi(C))\ge c>0$. $\blacksquare$
