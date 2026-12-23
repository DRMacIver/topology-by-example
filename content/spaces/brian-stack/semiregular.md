---
value: false
status: lean
lean: TopologyByExample.BrianStack.not_semiregularSpace
---
Every level meets every open interval, since it meets every uncountable closed subset of $\mathbb R$.

Choose $x\in X_1$. The set $B(x,\mathbb R)=\{x\}\cup X_0$ is an open neighbourhood of $x$. Suppose that there is a regular open set $V$ with $x\in V\subseteq B(x,\mathbb R)$. Since $V$ is open, there is a Euclidean open neighbourhood $U$ of $x$ with $B(x,U)\subseteq V$. In particular $U\cap X_0\subseteq V$. Choose a point $y\ne x$ in $U\cap X_1$. Every neighbourhood of $y$ contains $U'\cap X_0$ for some Euclidean open neighbourhood $U'\subseteq U$ of $y$, and so it meets $V$. Hence $y\in\overline V$. So the open set $B(y,U)=\{y\}\cup(U\cap X_0)$ is contained in $\overline V$, and $y$ is an interior point of $\overline V$. Since $V$ is regular open, $y\in V\subseteq\{x\}\cup X_0$. This is a contradiction, because $y\ne x$ and $y\in X_1$. $\blacksquare$
