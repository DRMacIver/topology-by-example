---
value: true
status: lean
lean: inferInstance
---
When the first player marks a point $x$ in an open set $U$, the second player answers $\{x\}$ if $x$ is isolated, and $U$
otherwise. Let $U_0\supseteq U_1\supseteq\cdots$ be the open sets played by the first player and $x_n\in U_n$ the marked
points.

If some $x_n$ is isolated, then $U_m\subseteq\{x_n\}$ for all $m>n$, and as $x_m\in U_m$, the point $x_n$ belongs to all
the sets played.

Otherwise every $x_n$ is a node. Then $\{\alpha:e_\alpha\notin U_n\}$ is [countable](index.md) for each $n$. So there is
an $\alpha<\omega_1$ with $e_\alpha\in U_n$ for all $n$. $\blacksquare$
