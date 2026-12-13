---
value: false
status: lean
lean: TopologyByExample.Pol.not_submeta
---
Consider the open cover by the sets $B_\xi$. We show that for any sequence $(\mathcal V_n)$ of open refinements some point belongs to uncountably many members of every $\mathcal V_n$.

For a finite sequence $p$ of countable ordinals, let $C(p,\xi)$ consist of the points of $B_\xi$ extending $p$. For each $n$ put
$$
D(p,n)=\{\xi<\omega_1:C(p,\xi)\subseteq V\text{ for some }V\in\mathcal V_n\}.
$$
Construct $x$ recursively. After choosing its first $k$ coordinates, forming $p$, take $x(k)$ to be an upper bound of all the bounded sets among the $D(p,n)$. This is possible since countably many countable ordinals have a countable upper bound.

Suppose only countably many members of $\mathcal V_n$ contain $x$. Their union lies in some $B_\beta$ since each refines the original cover. Choose one such member $V$. By the definition of the topology, some prefix $p$ of $x$, of length $k$ say, and some $\alpha$ satisfy $x\in C(p,\alpha)\subseteq V$. For any $\xi>\max\{\alpha,\beta\}$, the set $C(p,\xi)$ contains both $x$ and the point obtained by changing $x(k)$ to $\beta$. The latter point is outside $B_\beta$, so this cylinder cannot lie in any member of $\mathcal V_n$. Thus $D(p,n)$ is bounded. But $\alpha\in D(p,n)$, forcing $x(k)\ge\alpha$ by construction, contrary to $x\in B_\alpha$. $\blacksquare$
