---
value: true
status: lean
lean: TopologyByExample.HiddenValues.Cone.totallyPathDisconnectedSpace
---
Let $\gamma$ be a path in $X$, defined on $[0,1]$. Suppose first that $f=\gamma(r)$ is an inner point for some $r$. The set $S$ of all $s\in[0,1]$ with $\gamma(s)=f$ is closed. Let $s\in S$. Since the set of inner points is open, there is a connected neighbourhood $N$ of $s$ such that $\gamma(N)$ consists of inner points. By the result on [connected sets of inner points](results/connected-sets-of-inner-points.md) the set $\gamma(N)$ has only one point, so $N\subseteq S$. Hence $S$ is open and closed, so $S=[0,1]$ and $\gamma$ is constant. If $\gamma$ has no inner point as a value, then it is a continuous map from $[0,1]$ to a discrete space with two points. So it is constant. A path in the layered topology is also a path in $X$. $\blacksquare$
