---
value: false
status: lean
lean: TopologyByExample.NyikosArcSpace.not_frechetUrysohnSpace
lean_proof: "TopologyByExample.NyikosArcSpace.not_frechetUrysohnSpace required_pos_diamond"
---
Since $X$ is separable and uncountable, it is not discrete; choose a nonisolated point $x \in X$ and a distinct point $w_0 \neq x$. Let $S$ be the union of the open edge interiors $(z, w_0)$ for $z \notin \{x, w_0\}$. Every open neighbourhood of $v(x)$ contains some $z \notin \{x, w_0\}$ and hence a collar of the edge $(z, w_0)$, so $v(x) \in \overline{S}$. Yet no sequence in $S$ converges to $v(x)$: if it visits some edge $(z_0, w_0)$ infinitely often, an open neighbourhood of $v(x)$ avoiding $z_0$ and $w_0$ separates it; otherwise it visits each edge only finitely often, and shrinking the collar at each $z$ toward $w_0$ gives an open neighbourhood of $v(x)$ missing the entire sequence. $\blacksquare$
