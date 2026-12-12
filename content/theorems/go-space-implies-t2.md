---
name: Every GO-space is Hausdorff
kind: implication
hypotheses: [go-space]
conclusion: t2
status: lean
lean: TopologyByExample.t2_of_go
---
## Statement

Every GO-space is Hausdorff.

## Proof

For $x<y$, choose a convex neighbourhood of $x$ missing $y$, using T₁.
It lies entirely below $y$. Likewise $y$ has a neighbourhood entirely above $x$.
Thus the open rays are open. If $x<z<y$, the rays below and above $z$ separate
$x$ and $y$. If there is no such $z$, use the ray below $y$ and the ray above $x$. $\blacksquare$
