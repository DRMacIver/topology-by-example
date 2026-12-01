---
name: The universal extension property of the evaluation compactification
kind: general
status: lean
lean: TopologyByExample.StoneCechConstruction.existsUnique_extension
references:
  - {source: steen-seebach-2e, locator: 'Example 110, item 2, p. 130'}
concerns:
  properties: [compact, t2]
---
## Statement

For a topological space $X$, let $K_X$ be the closure of the evaluation image
of $X$ in $[0,1]^{C(X,[0,1])}$, with evaluation map $e_X:X\to K_X$.
If $Y$ is compact Hausdorff, every continuous map $f:X\to Y$ has a unique
continuous extension $\bar f:K_X\to Y$ satisfying $\bar f\circ e_X=f$.

## Proof

For each $g\in C(Y,[0,1])$, the composite $g\circ f$ is a coordinate of the
cube containing $K_X$. Taking all these coordinates gives a continuous map
$$F:[0,1]^{C(X,[0,1])}\longrightarrow[0,1]^{C(Y,[0,1])},\qquad
F(z)(g)=z(g\circ f).$$
It satisfies $F\circ e_X=e_Y\circ f$. Since $e_X(X)$ is dense in $K_X$,
continuity gives $F(K_X)\subseteq\overline{e_Y(f(X))}\subseteq K_Y$.

The map $e_Y$ is an embedding by the
[evaluation construction](stone-cech-evaluation-compactification.md).
Its image is compact, hence closed, and dense in $K_Y$, so it is a
homeomorphism from $Y$ onto $K_Y$. Thus $e_Y^{-1}\circ F|_{K_X}$ is the
required extension. Two continuous maps from $K_X$ to the Hausdorff space
$Y$ agreeing on its dense subset $e_X(X)$ agree everywhere, proving
uniqueness. $\blacksquare$
