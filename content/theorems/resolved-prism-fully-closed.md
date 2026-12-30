---
name: 'The projection from the resolved prism is fully closed'
kind: general
concerns:
  properties: [compact, t2, second-countable]
status: lean
lean: TopologyByExample.LuzinResolution.fullyClosed
---
## Statement

The projection $\pi:X_E\to B$ from the
[resolved prism](resolved-prism.md) is fully closed. It is
continuous and closed, and if $A,B'$ are disjoint closed subsets
of $X_E$ then $\pi[A]\cap\pi[B']$ is finite.

## Proof

Continuity is immediate. The map is closed by compactness of $X_E$
and Hausdorffness of the prism. Consider the compact set

$$
K=\{(p,q)\in A\times B':\pi(p)=\pi(q)\}.
$$

Each pair consists of distinct points in one fibre, so they differ
at some coordinate $z_x$. The sets
$\{(p,q):z_x(p)\ne z_x(q)\}$ are open. Finitely many of them
cover $K$. A pair in $K$ can differ at $z_x$ only if the common
projection is $(x,0,0)$. Thus the finite subcover gives a finite
list of all possible common projected points. $\blacksquare$
