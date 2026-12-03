---
value: true
status: lean
lean: TopologyByExample.LexicographicIntegerOmegaOne.instParacompactSpace
---
## Proof

Let $\mathcal{U}$ be an open cover of $\mathbb{Z}^{\omega_1}$. Since [the cylinders form a neighbourhood base](zero-dimensional.md), for each $x \in \mathbb{Z}^{\omega_1}$ there is a countable ordinal $\alpha < \omega_1$ such that $C_\alpha(x)$ lies in some member of $\mathcal{U}$; let $\alpha(x)$ be the least such ordinal.

Any two cylinders that intersect are nested: if $z \in C_\alpha(x) \cap C_\beta(y)$ with $\alpha \le \beta$, then $x$ and $y$ both agree with $z$ at all coordinates below $\alpha$, so $C_\beta(y) \subseteq C_\alpha(x) = C_\alpha(y)$. Suppose now that $C_{\alpha(x)}(x)$ and $C_{\alpha(y)}(y)$ meet, with $\alpha(x) \le \alpha(y)$ without loss of generality. Then $C_{\alpha(x)}(y) = C_{\alpha(x)}(x)$ already lies in some member of $\mathcal{U}$, so minimality of $\alpha(y)$ forces $\alpha(y) = \alpha(x)$ and hence $C_{\alpha(y)}(y) = C_{\alpha(x)}(x)$.

Therefore the distinct cylinders in $\{C_{\alpha(x)}(x) : x \in \mathbb{Z}^{\omega_1}\}$ form a pairwise disjoint open cover refining $\mathcal{U}$. This refinement is locally finite because each chosen cylinder is an open neighbourhood meeting only itself. $\blacksquare$
