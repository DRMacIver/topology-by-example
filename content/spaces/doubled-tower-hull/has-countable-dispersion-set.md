---
value: false
status: lean
lean: TopologyByExample.TowerHull.not_hasCountableDispersionSet
---
For $s,t\in[0,1]$ let $u=\frac{1+s}4$ and $v=\frac{1+t}4$, and let $g(s,t)=u\,c(0)+(1-u)\big(v\,c(1)+(1-v)\,c(2)\big)$. This is a point of the convex set $K$. The map $g$ is continuous. It is injective, because the coordinates of $g(s,t)$ at the natural numbers $0$ and $1$ are $u$ and $(1-u)v$, with $1-u>0$. The points of $A\cup\{0\}$ have the coordinate $0$ at the natural number $0$, so $g(s,t)$ is not one of them. Hence $(s,t)\mapsto (g(s,t),0)$ is a continuous injective map from $[0,1]^2$ to the space. Let $D$ be a countable set of points of the space. Then for some $s$ the set $\{(g(s,t),0):t\in[0,1]\}$ is disjoint from $D$. It is connected and has more than one point. So the complement of $D$ is not totally disconnected. $\blacksquare$
