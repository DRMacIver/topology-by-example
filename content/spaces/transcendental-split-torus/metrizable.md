---
value: false
status: lean
lean: TopologyByExample.TranscendentalSplitTorus.not_metrizable
---
Suppose that $X$ is metrizable. As it is [compact](compact.md), it has a countable base. For $t\in(0,\frac12)$ choose a member $G_t$ of this base with
$$
(u(t),+)\in G_t\subseteq B_{1/4}(u(t),+).
$$
We show that $G_t\neq G_{t'}$ for $t\ne t'$, which is a contradiction. Let $G_t=G_{t'}$. Then $(u(t),+)\in B_{1/4}(u(t'),+)$, so $u(t)=u(t')+v(s)+u(x)$ with $|s|<\frac14$ and $0\le x<\frac14$. Since $|s|+|x-(t-t')|<\frac14+\frac34$, the second fact in the
[proof on leaves](results/leaves.md) gives $t-t'=x\ge0$. By symmetry $t'-t\ge0$. So $t=t'$. $\blacksquare$
