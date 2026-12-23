---
value: true
status: lean
lean: instance
---
The space $X$ is [locally connected](../dyadic-steps-roy-lattice-upper/index.md), and it is T₁. Let $U$ be an open neighbourhood of a point $z\in Y$.

If $z=c_n(x)$ with $x\ne b$, choose a connected open neighbourhood $V$ of $x$ in $X$ with $b\notin V$ and $c_n(V)\subseteq U$. Then $c_n(V)$ is a connected open neighbourhood of $z$.

Let $z=p$. For each $n$ let $V_n=X$ if $c_n(X)\subseteq U$, and otherwise let $V_n$ be a connected open neighbourhood of $b$ in $X$ with $c_n(V_n)\subseteq U$. The set $\{n:V_n=X\}$ contains $\{n:c_n(X)\subseteq U\}$, so it belongs to $\mathcal U$. So $W=\bigcup_nc_n(V_n)$ is an open neighbourhood of $p$ contained in $U$. It is a union of connected sets that contain $p$, so it is connected. $\blacksquare$
