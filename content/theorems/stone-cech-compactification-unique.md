---
name: Uniqueness of the Stone–Čech compactification
kind: general
status: lean
lean: TopologyByExample.StoneCechConstruction.existsUnique_homeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 110, item 3, pp. 130–131'}
concerns:
  properties: [compact, t2]
---
## Statement

Let $X$ be a topological space with canonical Stone–Čech map $\eta : X \to \beta X$.
Suppose $K$ is a compact Hausdorff space, $i : X \to K$ is a continuous map with dense image, and there exists a continuous map $r : K \to \beta X$ satisfying $r \circ i = \eta$.
Then there is a unique homeomorphism $h : \beta X \to K$ such that $h \circ \eta = i$.

## Proof

By the universal property of $\beta X$, the continuous map $i : X \to K$ into the compact Hausdorff space $K$ extends to a continuous map $h : \beta X \to K$ with $h \circ \eta = i$.
Then $r \circ h : \beta X \to \beta X$ is continuous and satisfies $(r \circ h) \circ \eta = r \circ i = \eta$.
Because $\eta(X)$ is dense in $\beta X$ and $\beta X$ is Hausdorff, $r \circ h$ agrees with the identity map on $\beta X$.
Likewise, $h \circ r : K \to K$ is continuous and satisfies $(h \circ r) \circ i = h \circ \eta = i$; since $i(X)$ is dense in the Hausdorff space $K$, $h \circ r$ agrees with the identity map on $K$.
Thus $h$ and $r$ are inverse homeomorphisms.

If $h' : \beta X \to K$ is any continuous map satisfying $h' \circ \eta = i$, then $h'$ and $h$ agree on the dense subset $\eta(X)$ of $\beta X$; since $K$ is Hausdorff, $h' = h$. $\blacksquare$

In particular, any compact Hausdorff space $K$ equipped with a continuous dense-image map $i : X \to K$ satisfying the universal extension property for continuous maps into compact Hausdorff spaces admits a continuous extension $r : K \to \beta X$ of $\eta$, and is therefore uniquely homeomorphic to $\beta X$ via a homeomorphism commuting with the maps from $X$.
