---
value: true
status: lean
lean: instance
---
The space $X$ is [semiregular and Hausdorff](../dyadic-steps-roy-lattice-upper/index.md). Let $U$ be an open neighbourhood of a point $z\in Y$. We find a regular open neighbourhood of $z$ contained in $U$.

*The points $z\ne p$.* Let $z=c_n(x)$ with $x\ne b$. Choose a regular open neighbourhood $V$ of $x$ in $X$ with $c_n(V)\subseteq U$ and $b\notin\overline V$. Then $c_n(V)$ is open. The closure of $c_n(V)$ is $c_n(\overline V)$, since the [retraction $r_n$ of $Y$ onto the $n$-th copy](urysohn.md) is continuous and maps all other copies to $b\notin\overline V$. So the interior of this closure is $c_n(\operatorname{int}\overline V)=c_n(V)$.

*The point $p$.* For each $n$ let $V_n=X$ if $c_n(X)\subseteq U$, and otherwise let $V_n$ be a regular open neighbourhood of $b$ in $X$ with $c_n(V_n)\subseteq U$. The set $\{n:V_n=X\}$ contains $\{n:c_n(X)\subseteq U\}$, so it belongs to $\mathcal U$. So $W=\bigcup_nc_n(V_n)$ is an open neighbourhood of $p$ contained in $U$. For each $n$ the set $c_n(X\setminus\overline{V_n})$ is open and disjoint from $W$. Hence $c_n^{-1}(\overline W)\subseteq\overline{V_n}$. The set $c_n^{-1}(\operatorname{int}\overline W)$ is open and contained in $\overline{V_n}$, so it is contained in $V_n$. Hence $\operatorname{int}\overline W=W$. $\blacksquare$
