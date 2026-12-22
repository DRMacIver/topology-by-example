---
value: false
status: lean
lean: TopologyByExample.DoubledEventuallyConstantGraph.not_totallySeparatedSpace
---
Suppose that there is an open and closed set $G$ that contains $(c,0)$ and not $e$. The complement of $G$ is a neighbourhood of $e$. A basic neighbourhood restricts the values of the function at only finitely many ordinals. So there is $\beta<\omega_1$ such that $G$ contains no point $(x,1)$ for which $x$ has the value $a$ on $[0,\beta]$.

The set $G\cap Y$ is open and closed in $Y$ and contains $(c,0)$. By the result on [second coordinates in open and closed sets](../eventually-constant-graph/results/clopen-sets-second-coordinate.md), with $u=a$ and $v=b$, there is $\gamma\ge\beta$ such that $G$ contains the point $(x,1)$, where $x$ has the value $a$ on $[0,\gamma]$ and the value $b$ afterwards. This is a contradiction. $\blacksquare$
