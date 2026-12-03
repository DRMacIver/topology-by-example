---
value: true
status: lean
lean: TopologyByExample.UniformConeCorkscrew.pseudocompactSpace
---
Define $p : X \times I \to C(X)$ by $p(x, 0) = v$ and $p(x, t) = (x, t)$ for $t \in (0, 1]$. The map $p$ is surjective, and it is continuous: for an open set $U \subseteq C(X)$, if $v \notin U$ then $p^{-1}(U) = U \subseteq X \times (0, 1]$ is open in $X \times I$; if $v \in U$, then $X \times (0, \varepsilon) \subseteq U$ for some $\varepsilon > 0$, so
$$p^{-1}(U) = \bigl(X \times [0, \varepsilon)\bigr) \cup \bigl(U \cap (X \times (0, 1])\bigr)$$
is a union of two open sets in $X \times I$.

Since $X$ is [pseudocompact](../tychonoff-corkscrew/pseudocompact.md) and $I = [0, 1]$ is compact, $X \times I$ is pseudocompact by [pseudocompactness of products with compact factors](../../theorems/product-pseudocompact-compact-factor.md). For any continuous $f : C(X) \to \mathbb{R}$, the composition $f \circ p : X \times I \to \mathbb{R}$ is continuous and therefore bounded; because $p$ is surjective, $f$ is bounded on $C(X)$. Hence $C(X)$ is pseudocompact. $\blacksquare$
