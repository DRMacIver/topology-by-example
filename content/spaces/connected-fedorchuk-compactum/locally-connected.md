---
value: false
status: lean
lean: TopologyByExample.ConnectedFedorchuk.not_locallyConnectedSpace
---
Let $\alpha\ge1$ be a stage at which the point $p_\alpha$ of $X_\alpha$ is split. For $x\in X$ let $\delta(x)$ be the distance from $x|_\alpha$ to $p_\alpha$ in the pseudometric of that stage, and let $g(x)=x_\alpha$ be the new coordinate. Both functions are continuous. The number $\delta(x)$ is $0$ if and only if $x|_\alpha=p_\alpha$. If $\delta(x)>0$, then $x_\alpha$ is the value of the splitting map at $x|_\alpha$, and this value depends only on $\delta(x)$.

The splitting map takes each value of a dense sequence in $[0,1]$ at points of $X_\alpha\setminus\{p_\alpha\}$ arbitrarily near $p_\alpha$, and every point of $X_\alpha$ is the restriction of a point of $X$. So there are $u\ne v$ such that $g$ takes the values $u$ and $v$ at points where $\delta$ is positive and arbitrarily small. The space is [compact](compact.md), so it is not locally connected by the theorem on [oscillating functions on compact locally connected spaces](../../theorems/compact-oscillating-function-not-locally-connected.md). $\blacksquare$
