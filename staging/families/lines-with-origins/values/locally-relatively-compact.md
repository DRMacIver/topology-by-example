---
property: locally-relatively-compact
value: true
when: [finite]
status: lean
lean: TopologyByExample.LineWithOrigins.locallyRelativelyCompactSpace
---
For a set $A \subseteq \mathbb{R}$ write $\widehat{A} = \bigcup_{k \in I} \varphi_k(A)$. Then
$\varphi_j^{-1}(\widehat{A}) = A$ for every $j$, so $\widehat{A}$ is closed when $A$ is closed.
Each $\varphi_k$ is continuous, being the composite of the inclusion of
$\mathbb{R} \times \{k\}$ in $\mathbb{R} \times I$ and the quotient map, so $\widehat{A}$ is
compact when $A$ is compact, as a finite union of compact sets.

Let $q = \varphi_i(x)$ be a point. The set $V = \varphi_i((x - 1, x + 1))$ contains $q$ and is
open: $\varphi_k^{-1}(V)$ is $(x - 1, x + 1)$ for $k = i$ and $(x - 1, x + 1) \setminus \{0\}$
otherwise. Let $A = [x - 1, x + 1]$. Then $V \subseteq \widehat{A}$, and $\widehat{A}$ is closed,
so $\overline{V} \subseteq \widehat{A}$; as $\widehat{A}$ is compact, so is its closed subset
$\overline{V}$. $\blacksquare$
