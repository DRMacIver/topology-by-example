---
value: true
status: lean
lean: instance
---
The sets $\Box U$ with $U\subseteq C$ open and closed [form a base](index.md). We show that they are regular open. Let $W$ be the interior of the closure of $\Box U$ and let $s\in W$. There is an open set $V\subseteq C$ with $s\in\Box V\subseteq W$.

Suppose that $x\in s\setminus U$. The set $V\setminus U$ is an open neighbourhood of $x$. The Cantor set has no isolated points, so $V\setminus U$ contains a point $y\ne x$. Then $\{x,y\}\in\Box V\subseteq\overline{\Box U}$. But $\Box(C\setminus U)$ is a neighbourhood of $\{x,y\}$ that does not meet $\Box U$, a contradiction. Hence $s\in\Box U$. $\blacksquare$
