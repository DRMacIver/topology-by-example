---
value: true
status: lean
lean: instance
---
The space $X$ is [locally connected](../dyadic-steps-roy-lattice-upper/index.md), and it is T₁. Let $U$ be an open neighbourhood of a point $(x,y)\in Y$.

If $y\ne b$, choose a connected open neighbourhood $V$ of $y$ in $X$ with $b\notin V$ and $\{x\}\times V\subseteq U$. Then $\{x\}\times V$ is a connected open neighbourhood of $(x,y)$.

Let $y=b$. Choose a connected open neighbourhood $O$ of $x$ in $X$ with $O\times\{b\}\subseteq U$. For each $s\in O$ choose a connected open neighbourhood $V_s$ of $b$ in $X$ with $\{s\}\times V_s\subseteq U$. Then $W=\bigcup_{s\in O}\{s\}\times V_s$ is an open neighbourhood of $(x,b)$ contained in $U$. It is the union of the connected set $O\times\{b\}$ and the connected sets $\{s\}\times V_s$, which all meet $O\times\{b\}$. So $W$ is connected. $\blacksquare$
