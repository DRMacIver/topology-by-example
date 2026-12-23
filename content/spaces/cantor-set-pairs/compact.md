---
value: true
status: lean
lean: instance
---
*Claim. For each open and closed set $U\subseteq C$ the set $\Box U$ is compact.* Let $\mathcal U$ be an ultrafilter on $\Box U$. Write each $s\in\Box U$ as $s=\{x_s,y_s\}$. The set $U$ is compact, so the images of $\mathcal U$ under $s\mapsto x_s$ and $s\mapsto y_s$ converge to points $x,y\in U$.

If $x\ne y$, then $\mathcal U$ converges to $\{x,y\}\in\Box U$: let $V$ be an open set that contains $x$ and $y$. Then $\mathcal U$ contains the set of all $s$ with $x_s\in V$ and $y_s\in V$, that is, with $s\in\Box V$.

If $x=y$, choose $z\in U$ with $z\ne x$. This is possible, since $U$ is open and the Cantor set has no isolated points. In the same way $\mathcal U$ converges to $\{x,z\}\in\Box U$.

The space is $\Box C$. $\blacksquare$
