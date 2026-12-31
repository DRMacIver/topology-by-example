---
name: 'Fibre saturation with a second countable label'
kind: general
concerns:
  properties: [pseudocompact, second-countable, tychonoff-space]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.labelled
---
## Statement

Let $M$ be [pseudocompact](../properties/pseudocompact.md),
$Y$ second countable and [Tychonoff](../properties/tychonoff-space.md),
and let $f:M\to X_E$, $g:M\to Y$ be continuous,
where $X_E$ is the [resolved prism](resolved-prism.md). Assume the
[Luzin condition](luzin-resolution-sites.md) on $E$.

There is a countable $C\subseteq E$ such that whenever $x\notin C$
and $f(m)\in F_x$, every $q\in F_x$ occurs as $f(m')$ for some
$m'$ with $g(m')=g(m)$.

## Proof

For a member $W$ of a countable base of $Y$ put

$$
S_W=\{x\in E:f[g^{-1}[W]]\cap F_x\ne\varnothing\}.
$$

Take $C=\bigcup_W(S_W\setminus\operatorname{int}\overline{S_W})$.
The Luzin condition makes this countable.

Suppose $x\notin C$ and $f(m)\in F_x$. Fix $q\in F_x$ and a
basic neighbourhood $U\times V$ of $(q,g(m))$. Choose $W$ with
$g(m)\in W\subseteq V$. Then $x\in S_W$ and hence
$x\in\operatorname{int}\overline{S_W}$. By
[fibre saturation](resolved-prism-saturation.md),
$U$ meets $f[g^{-1}[W]]$. Thus $U\times V$ meets $(f,g)[M]$.

The product $X_E\times Y$ is completely regular and first countable
Hausdorff, so its points are $G_\delta$ sets.
[The image of $(f,g)$ is closed](pseudocompact-images-gdelta-points.md)
and must contain $(q,g(m))$. $\blacksquare$
