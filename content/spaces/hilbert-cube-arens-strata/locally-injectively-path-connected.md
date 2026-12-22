---
value: true
status: lean
lean: instance
---
Let $x$ be a point and let $U\cap r^{-1}(W)$ be a basic neighbourhood of it. The interval $[0,1]$ is path connected and locally path connected, so there are $N\in\mathbb N$ and path connected open sets $V_k\subseteq[0,1]$ for $k<N$ with $x\in\{y:y_k\in V_k\text{ for }k<N\}\subseteq U$.

The point $r(x)$ has an open neighbourhood $W'\subseteq W$ whose points are joined to each other by finite sequences in $W'$ such that, for any two consecutive terms, one of them belongs to every neighbourhood of the other. If $r(x)=o$, then $W=P$, and we take $W'=P$. If $r(x)=e$ or $r(x)=q_{m,n}$, we take $W'=\{r(x)\}$. If $r(x)=p_{m,n}$, we take
$W'=\{p_{m,n},q_{m,n},e\}$. If $r(x)=\omega$, we let $W'$ consist of $\omega$, $e$ and all $p_{m,n}$ and $q_{m,n}$ with $p_{m,n},q_{m,n}\in W$. This works because $e$ belongs to every neighbourhood of $o$, $\omega$ and $p_{m,n}$, and $q_{m,n}$ belongs to every neighbourhood of $p_{m,n}$.

By the theorem on [paths in the refinement of a countable power](../../theorems/dense-fibre-refinement-of-power-paths.md) the open neighbourhood
$\{y:y_k\in V_k\text{ for }k<N\text{ and }r(y)\in W'\}$ of $x$ is path connected. So the space is locally path connected. Its topology is finer than that of the Hausdorff space $X$, so it is also Hausdorff, and
[locally path connected Hausdorff spaces are locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md). $\blacksquare$
