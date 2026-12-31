---
name: Bing's shrinking criterion for compact metric spaces
kind: general
concerns:
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.ConeSquare.SmallFibres.near
---
## Statement

Let $p\colon X\to Y$ be a continuous surjection between compact metric spaces.
Suppose that for each $\varepsilon>0$ there is a homeomorphism $h$ of $X$ with
$$
d_Y(p(hx),p(x))<\varepsilon,\qquad
p(x)=p(x')\ \Longrightarrow\ d_X(hx,hx')<\varepsilon.
$$
Then homeomorphisms from $X$ to $Y$ approximate $p$ uniformly.

## Proof

If $X$ is empty, so is $Y$, and $p$ is a homeomorphism. Otherwise take the
closure $M$ of all $p\circ g$ for homeomorphisms $g$ of $X$, in the uniform
metric on continuous maps to $Y$. This metric is complete. A Cauchy sequence
converges pointwise by completeness of $Y$, the uniform Cauchy bound passes to
the limit, and a uniform limit of continuous maps is continuous. As a closed
subspace, $M$ is complete too. Every member is onto. A compact image missing
a point of $Y$ would be at positive distance from it.

For $\delta>0$ let $U_\delta$ consist of the maps in $M$ that distinguish
any two points at distance at least $\delta$. This is open. On the compact
set of such pairs the distance between the two images has a positive
minimum, unless there are no such pairs, in which case $U_\delta=M$.

Each $U_\delta$ is dense. To approximate $p\circ g$, take $\varepsilon$
smaller than the desired error and small enough that $g^{-1}$ sends pairs
at distance less than $\varepsilon$ to pairs at distance less than $\delta$.
For the homeomorphism $h$ in the hypothesis,
$p\circ h^{-1}\circ g$ differs from $p\circ g$ by less than
$\varepsilon$ at each point. Its fibres are the sets
$g^{-1}(h(p^{-1}(y)))$, so it belongs to $U_\delta$.

By the [Baire category theorem](completely-metrizable-implies-baire.md),
$\bigcap_{n\ge 1}U_{1/n}$ is dense in $M$. Its members are continuous
bijections from a compact space to a Hausdorff space, hence homeomorphisms.
In particular they approximate $p$. $\blacksquare$
