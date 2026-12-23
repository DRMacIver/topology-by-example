---
value: true
status: lean
lean: instance
---
The space $X$ is [semiregular and Hausdorff](../dyadic-steps-roy-lattice-upper/index.md). Let $U$ be an open neighbourhood of a point $(x,y)\in Y$. We find a regular open neighbourhood of $(x,y)$ contained in $U$.

*The points outside the base.* Let $y\ne b$. Choose a regular open neighbourhood $V$ of $y$ in $X$ with $\{x\}\times V\subseteq U$ and $b\notin\overline V$. The set $\{x\}\times V$ is open. Its closure is $\{x\}\times\overline V$, since the [retraction $r_x$ of $Y$ onto the tooth over $x$](urysohn.md) is continuous and maps the points outside this tooth to $b\notin\overline V$. The interior of this closure is $\{x\}\times\operatorname{int}\overline V=\{x\}\times V$.

*The points of the base.* Let $y=b$. Choose a regular open neighbourhood $O$ of $x$ in $X$ with $O\times\{b\}\subseteq U$. For each $s\in O$ choose a regular open neighbourhood $V_s$ of $b$ in $X$ with $\{s\}\times V_s\subseteq U$. Then $W=\bigcup_{s\in O}\{s\}\times V_s$ is an open neighbourhood of $(x,b)$ contained in $U$.

Let $I=\operatorname{int}\overline W$. The first projection is [continuous](urysohn.md), so $\overline W\subseteq\overline O\times X$. The set $\{s:(s,b)\in I\}$ is open and contained in $\overline O$, so it is contained in $O$. Now let $(s,t)\in I$ with $t\ne b$. If $s\notin O$, then $\{s\}\times(X\setminus\{b\})$ is an open neighbourhood of $(s,t)$ disjoint from $W$, a contradiction. So $s\in O$. The set $\{s\}\times(X\setminus\overline{V_s})$ is open and disjoint from $W$. So $\{t':(s,t')\in I\}$ is an open set contained in $\overline{V_s}$, and hence it is contained in $V_s$. In all cases the points of $I$ belong to $W$, and so $I=W$. $\blacksquare$
