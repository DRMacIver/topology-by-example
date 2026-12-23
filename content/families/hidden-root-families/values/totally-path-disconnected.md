---
property: totally-path-disconnected
value: true
status: lean
lean: TopologyByExample.HiddenValues.Tree.totallyPathDisconnectedSpace
---
Let $\gamma:[0,1]\to X$ be a path. We write $a_t(r)$ and $b_t(r)$ for the members of the pair at $t$ of the point $\gamma(r)$.

We show that $r\mapsto a_t(r)$ is continuous. Let $r_n$ converge to $r$ in $[0,1]$. There is some $i\in I$ such that the countably many points $\gamma(r)$ and $\gamma(r_n)$ are regular at the child $q=(i,t)$. The values of $s_q$ at these points are $s(0,a_t(r))$ and $s(0,a_t(r_n))$. Since $s_q\circ\gamma$ is continuous, $s(0,a_t(r_n))$ converges to $s(0,a_t(r))$. As $c\mapsto s(0,c)$ is an embedding of $C$, the sequence $a_t(r_n)$ converges to $a_t(r)$.

The Cantor set is totally disconnected, so $a_t(r)$ is a constant $a$. Now $r\mapsto s(a,b_t(r))$ is continuous, and $c\mapsto s(a,c)$ is an embedding of $C$. So $r\mapsto b_t(r)$ is continuous, and hence constant. This holds for all $t\in T$. By the [determination property](../index.md) the path $\gamma$ is constant. A path in the layered topology is also a path in $X$. $\blacksquare$
