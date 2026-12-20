---
name: A base of principal upper set interiors in strongly locally homogeneous C-spaces
kind: general
concerns: {properties: [strongly-locally-homogeneous, c-space, well-based]}
status: lean
lean: TopologyByExample.StrongLocalNested.basis
---
## Statement

In a [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$C$-space](../properties/c-space.md), the sets
$\operatorname{int}(\uparrow x)$ form a base in which any two
intersecting members are comparable by inclusion. Here
$\uparrow x=\{z:x\le z\}$ for the specialisation preorder
$x\le z$ defined by $x\in\overline{\{z\}}$.

## Proof

If $U$ is open and $z\in U$, the $C$-space property gives $x\in U$
with $z\in\operatorname{int}(\uparrow x)$. Since open sets are upward
closed, $\uparrow x\subseteq U$. This proves the base assertion.

Suppose $z$ belongs to both $\operatorname{int}(\uparrow x)$ and
$\operatorname{int}(\uparrow y)$. Then $x\le z$ and $y\le z$.
By the [chain property of point closures](strong-local-tree-chain.md)
we have $x\le y$ or $y\le x$. In the first case
$\uparrow y\subseteq\uparrow x$, and in the second case the reverse
inclusion holds. Taking interiors preserves either inclusion. $\blacksquare$
