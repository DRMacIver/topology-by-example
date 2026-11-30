---
value: true
status: lean
lean: TopologyByExample.LongCircle.pathPreconnectedSpace
---
Define $f : L \to M^*$ by $f(0) = \infty$ and $f(x) = x$ for $x \ne 0$. It is onto. We show that it is
continuous; since the long ray is [path connected](../long-ray/path-connected.md), any two points of
$M^*$, say $f(x)$ and $f(y)$, are then joined by the image under $f$ of a path from $x$ to $y$.

*Continuity at $x \ne 0$.* The set $M$ is open in $L$, and on it $f$ is the inclusion of $M$ in $M^*$,
which is continuous.

*Continuity at $0$.* Let $N(a, b)$ be a basic neighbourhood of $f(0) = \infty$. The set
$\{x \in L : x < a\}$ is an open neighbourhood of $0$ in $L$, and $f$ maps it into $N(a, b)$: it
sends $0$ to $\infty$, and any other point $x < a$ to itself, which lies in $N(a, b)$. $\blacksquare$
