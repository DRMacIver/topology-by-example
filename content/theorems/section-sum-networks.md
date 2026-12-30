---
name: Countable k-networks under compact-covering maps
kind: general
concerns: {properties: [countable-k-network]}
status: lean
lean: TopologyByExample.SectionSum.network_image
---
## Statement

Let $f:X\to Y$ be continuous. Suppose every compact subset of $Y$
is the image of some compact subset of $X$. If $X$ has a
[countable $k$-network](../properties/countable-k-network.md), then so
does $Y$.

## Proof

Take the images of the members of a countable $k$-network of $X$.
Given a compact $A\subseteq Y$ inside an open $V$, choose a compact
$B$ with $f(B)=A$. Cover $B$ by finitely many network members inside
$f^{-1}(V)$. Their images cover $A$ inside $V$. $\blacksquare$
