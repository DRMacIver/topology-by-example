---
value: true
status: lean
lean: instance
---
Let $S$ be a connected set. The projection to $C$ is continuous and $C$ is totally disconnected, so $S\subseteq\{c\}\times[0,1]$ for some $c$. The projection of $S$ to $[0,1]$ is connected. Suppose that $S$ has more than one
point. Then there are $u_0<u_1$ in $[0,1]$ with $\{c\}\times[u_0,u_1]\subseteq S$. Choose a rational $t\in(u_0,u_1)$ with $t\neq g(c)$. Then $r(c,t)=l$.

Suppose that $t<g(c)$. Consider the sets
$$
G=\{(d,u):u<t,\ r(d,u)\geq m\},\qquad H=\{(d,u):u>t\}\cup\{z:r(z)\geq l\}.
$$
They are open. They are disjoint, since $m$ and $l$ have no common upper bound. They cover $S$. Indeed, let $(c,u)\in S$. If $u>t$ or $u=t$, then $(c,u)\in H$. If $u<t$, then $u\neq g(c)$, so $r(c,u)\in\{l,m,m_1,m_2\}$ and
$(c,u)$ belongs to $H$ or $G$. Both sets meet $S$: we have $(c,t)\in H$, and there is $u\in(u_0,t)$ with $r(c,u)=m$, so $(c,u)\in G$. This contradicts the connectedness of $S$.

If $t>g(c)$, the same argument applies with the inequalities between $u$ and $t$ reversed and with $u\in(t,u_1)$ in the last step. $\blacksquare$
