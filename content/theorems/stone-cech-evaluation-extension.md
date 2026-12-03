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

For a topological space $X$, let $K_X$ be the closure of the image of the evaluation map $e_X : X \to I^{C(X, I)}$, $e_X(x)(g) = g(x)$.
If $Y$ is a compact Hausdorff space and $f : X \to Y$ is continuous, then there is a unique continuous map $\bar{f} : K_X \to Y$ satisfying $\bar{f} \circ e_X = f$.

## Proof

For each $g \in C(Y, I)$, the composite $g \circ f$ lies in $C(X, I)$, so we may define
$$F : I^{C(X, I)} \longrightarrow I^{C(Y, I)}, \qquad F(z)(g) = z(g \circ f).$$
Each coordinate of $F$ is a projection, so $F$ is continuous, and by construction $F \circ e_X = e_Y \circ f$. Since $e_X(X)$ is dense in $K_X$, continuity yields $F(K_X) \subseteq \overline{F(e_X(X))} = \overline{e_Y(f(X))} \subseteq K_Y$.

Because $Y$ is compact and Hausdorff, it is [normal](compact-t2-implies-normal.md) and hence [completely regular](normal-r0-implies-completely-regular.md). By the [evaluation construction](stone-cech-evaluation-compactification.md), $e_Y : Y \to K_Y$ is a dense topological embedding. Since $Y$ is compact and $K_Y$ is Hausdorff, the image $e_Y(Y)$ is closed as well as dense in $K_Y$, so $e_Y : Y \to K_Y$ is a homeomorphism. Putting $\bar{f} = e_Y^{-1} \circ F|_{K_X}$ gives a continuous map $K_X \to Y$ with $\bar{f} \circ e_X = e_Y^{-1} \circ e_Y \circ f = f$.

Any two continuous maps from $K_X$ to the Hausdorff space $Y$ that agree on the dense subset $e_X(X)$ agree on all of $K_X$, so $\bar{f}$ is unique. $\blacksquare$
