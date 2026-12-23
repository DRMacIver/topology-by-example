---
property: totally-path-disconnected
value: true
status: lean
lean: TopologyByExample.HiddenValues.Swap.totallyPathDisconnectedSpace
---
Let $\gamma$ be a path in the space of orbits, defined on $[0,1]$. For every $r\in[0,1]$ choose a point $z(r)$ in the orbit $\gamma(r)$. Let $a_t(r)$ and $b_t(r)$ be the members of its pair at $t$. If $r_n$ converges to $r$ and $G$ is an open subset of $X$ with $z(r)\in G$ and $\sigma(z(r))\in G$, then $z(r_n)\in G$ for almost all $n$, because $G^*$ is a neighbourhood of $\gamma(r)$. We call this property $(1)$.

*The function $a_t$ is constant.* Let $r_n$ converge to $r$. There is some $i\in I$ such that the points $z(r)$ and $z(r_n)$ are regular at the child $q=(i,t)$. So their pairs at $q$ are $(0,a_t(r))$ and $(0,a_t(r_n))$, and $\beta_q$ has the value $a_t(r)$ at $z(r)$ and at $\sigma(z(r))$. Let $W\subseteq C$ be an open set that contains $a_t(r)$. By $(1)$ for $G=\beta_q^{-1}(W)$ we have $a_t(r_n)=\beta_q(z(r_n))\in W$ for almost all $n$. So $a_t$ is a continuous function from $[0,1]$ to the totally disconnected space $C$. Hence it is constant, and we write $a_t$ for its value.

*First case.* Suppose that $a_t=0$ for all $t\in T$. Then $z(r)$ and $\sigma(z(r))$ have the same values under all maps $\beta_t$, so $\sigma(z(r))=z(r)$ by the [determination property](../index.md). By $(1)$ the function $r\mapsto\beta_t(z(r))$ is continuous, and hence constant. So $z(r)$ is constant.

*Second case.* Suppose that the element $a_{t_0}\in C$ has the digit $1$ at some place $m$. The points $z(r)$ and $\sigma(z(r))$ have the values $b_{t_0}(r)$ and $b_{t_0}(r)+a_{t_0}$ under $\beta_{t_0}$. Exactly one of these has the digit $0$ at the place $m$. Let $\tilde z(r)$ be this point of the orbit. For $t\in T$ let $g_t:X\to C$ be the function with $g_t(y)=\beta_t(y)$ if $\beta_{t_0}(y)$ has the digit $0$ at the place $m$, and $g_t(y)=\beta_t(y)+a_t$ otherwise. It is continuous, and $g_t$ has the value $\beta_t(\tilde z(r))$ at both points of the orbit $\gamma(r)$. By $(1)$ the function $r\mapsto g_t(z(r))$ is continuous, and hence constant. So $\beta_t(\tilde z(r))$ is constant for every $t\in T$, and $\tilde z(r)$ is constant by the [determination property](../index.md).

In both cases $\gamma$ is constant. $\blacksquare$
