---
value: false
status: lean
lean: TopologyByExample.OrdinalThreshold.not_semiregular
---
Some point $p_n$ is a limit of the points $x_\beta$. Otherwise each $A(\alpha_n,n)$ is empty for
some $\alpha_n<\omega_1$. Take $\beta$ and $b$ with $\alpha_n\le b<\beta$ for all $n$. Then
$x_\beta\in A(\alpha_n,n)$ for $n=e_\beta(b)$, a contradiction. Fix $n$ with $A(\alpha,n)\ne\varnothing$
for every $\alpha$.

The set $W$ of all points other than $p_n$ is open, since [countable sets are closed](countable-sets-closed.md),
and it contains $p_{n+1}$. We show that no regular open set $S$ satisfies $p_{n+1}\in S\subseteq W$.

Suppose $S$ is open and contains $p_{n+1}$. Then $A(\alpha,n)\subseteq A(\alpha,n+1)\subseteq S$ for some
$\alpha$, so $S\cup\{p_n\}$ is open. Every neighbourhood of $p_n$ contains some $A(\alpha',n)$, which meets
$A(\alpha,n)$ in the nonempty set $A(\max(\alpha,\alpha'),n)$. So $p_n\in\overline S$, and hence
$p_n\in\operatorname{int}\overline S$. If $S$ is regular open, then $p_n\in S$ and $S\not\subseteq W$.
$\blacksquare$
