---
value: true
status: lean
lean: TopologyByExample.Alpha.Slice.regularSpace
---
Every point $z \neq 0$ is isolated, and every singleton $\{z\}$ is closed because its complement $\mathbb{N} \setminus \{z\}$ is open: if $z = 0$ it contains only isolated points, and if $z \neq 0$ it contains $0$ and its complement $\{z\}$ is finite (hence meets every set $S \subseteq \mathbb{N}$ in a finite set). Given a point $x$ and a neighbourhood $S$ of $x$:
- If $0 \in S$, then $S$ itself is a closed neighbourhood of $x$ (its complement does not contain $0$ and is therefore open).
- If $0 \notin S$, then $x \neq 0$, so $\{x\}$ is a closed (and open) neighbourhood of $x$ contained in $S$.

Hence the space is regular. $\blacksquare$
