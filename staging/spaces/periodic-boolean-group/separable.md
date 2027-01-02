---
value: false
status: lean
lean: TopologyByExample.PeriodicBooleanGroup.Space.not_separableSpace
---
Suppose that $(y_n)_{n\in\mathbb N}$ is a dense sequence in $X$. For $j\in J$ let $g(j)=(\phi(y_n)_j)_{n\in\mathbb N}\in\mathbb F^{\mathbb N}$.

The function $g$ is injective. Indeed, if $g(j)=g(k)$, then the continuous functions $y\mapsto\phi(y)_j$ and $y\mapsto\phi(y)_k$ agree on a dense set, so they
are equal. But if $j\ne k$, then [property (C)](index.md) gives $r\in H$ with $\phi(0,r)_j=1$ and $\phi(0,r)_k=0$.

So $2^{\mathfrak c}=|J|\le|\mathbb F^{\mathbb N}|=\mathfrak c$, a contradiction. $\blacksquare$
