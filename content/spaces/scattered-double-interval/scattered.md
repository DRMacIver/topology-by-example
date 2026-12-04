---
value: true
status: lean
lean: TopologyByExample.ScatteredDoubleInterval.scatteredSpace
---
Let $S \subseteq X$ be nonempty.

- *Case $S$ meets the lower layer.* Choose $(t, 0) \in S$. The singleton $\{(t, 0)\}$ is open in $X$ and satisfies $\{(t, 0)\} \cap S = \{(t, 0)\}$, so $(t, 0)$ is isolated in $S$.
- *Case $S$ is contained in the upper layer.* Choose $(t, 1) \in S$. The set $U = \{(t, 1)\} \cup (I \times \{0\})$ is open in $X$ (taking $V = I$) and satisfies $U \cap S = \{(t, 1)\}$, so $(t, 1)$ is isolated in $S$.

In either case $S$ has an isolated point, so $X$ is scattered. $\blacksquare$
