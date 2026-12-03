---
name: The natural-number hull
status: lean
lean: TopologyByExample.GillmanJerisonLambda.naturalHullHomeomorph
references:
- source: gillman-jerison
  locator: 6.9(a)–6.10(b), pp. 89–91
---
## Statement

The closure $H = \overline{\mathbb{N}}^{\,\beta\mathbb{R}}$ is homeomorphic to $\beta\mathbb{N}$.

## Proof

Extending the inclusion $\mathbb{N} \hookrightarrow \beta\mathbb{R}$ gives a continuous map $\varphi : \beta\mathbb{N} \to \beta\mathbb{R}$. Since $\beta\mathbb{N}$ is compact and $\beta\mathbb{R}$ is Hausdorff, $\varphi(\beta\mathbb{N})$ is closed in $\beta\mathbb{R}$; because $\mathbb{N}$ is dense in $\beta\mathbb{N}$, it follows that $\varphi(\beta\mathbb{N}) = \overline{\mathbb{N}}^{\,\beta\mathbb{R}} = H$.

To see that $\varphi$ is injective, take any continuous function $f : \beta\mathbb{N} \to I$. Its restriction $f|_{\mathbb{N}}$ extends to a continuous function $\mathbb{R} \to I$ by the Tietze extension theorem, and then to a continuous function $g : \beta\mathbb{R} \to I$ by compactness of $I$. Then $g \circ \varphi$ agrees with $f$ on the dense set $\mathbb{N} \subseteq \beta\mathbb{N}$, so $g \circ \varphi = f$. Since $\beta\mathbb{N}$ is compact Hausdorff and hence completely regular, continuous maps into $I$ separate points of $\beta\mathbb{N}$, so $\varphi$ is injective.

Therefore $\varphi : \beta\mathbb{N} \to H$ is a continuous bijection from a compact space to a Hausdorff space, hence a homeomorphism. $\blacksquare$
