---
value: false
status: lean
lean: TopologyByExample.CohenModifiedPlank.not_pseudocompactSpace
---
For each $n \in \mathbb{N}$, let $x_n = (n, 0)$, and set $D = \{x_n : n \in \mathbb{N}\}$. Since $D$ is a countable subset disjoint from the top edge $E$, it is [clopen and discrete](results/countable-interior.md). Define $f : X \to \mathbb{R}$ by $f(x_n) = n$ for $n \in \mathbb{N}$ and $f(x) = 0$ for $x \in X \setminus D$. Because $D$ is open and discrete and $X \setminus D$ is open, $f$ is continuous on $X$. Since $f$ is unbounded, $X$ is not pseudocompact. $\blacksquare$
