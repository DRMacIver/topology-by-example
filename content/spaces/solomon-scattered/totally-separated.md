---
value: true
status: lean
lean: TopologyByExample.SolomonScattered.totallySeparatedSpace
---
Every point other than the apex $o$ has a neighbourhood base of clopen sets: for an isolated point $x \in (0, 1)$, its singleton $\{x\}$ is open and closed (every middle point has a basic neighbourhood omitting $x$, and $f^{-1}((x, 1])$ misses $\{x\}$); for a middle point $p_{r, s}$, each basic neighbourhood $\{p_{r, s}\} \cup ((s \cup s^*) \setminus K)$ is closed because distinct supports have finite intersection and every support has an upper bound $b < 1$ (so $f^{-1}((b, 1])$ misses it).

Furthermore, every singleton is closed: singletons in the isolated layer are closed as above, a middle singleton $\{p_{r, s}\}$ is avoided by isolated singletons, by any basic neighbourhood of any other middle point, and by $f^{-1}((r, 1])$, while $\{o\}$ is avoided by all basic neighbourhoods of isolated and middle points.

Given two distinct points of $X$, at least one of them is not the apex; call it $x$ and the other $y$. Since $X \setminus \{y\}$ is an open neighbourhood of $x$, there is a clopen neighbourhood $U$ of $x$ with $y \notin U$. Then $U$ and $X \setminus U$ are disjoint open sets covering $X$ that separate $x$ and $y$. $\blacksquare$
