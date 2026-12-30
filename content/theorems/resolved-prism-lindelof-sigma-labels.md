---
name: 'Saturating labelled images of Lindelöf Σ spaces'
kind: general
concerns:
  properties: [lindelof-sigma, second-countable, metrizable, compact]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.sigma_labelled
---
## Statement

Let $X_E$ be a [resolved prism](resolved-prism.md) whose sites
satisfy the [Luzin condition](luzin-resolution-sites.md). Suppose
$f:M\to X_E$ and $g:M\to Y$ are continuous, $M$ is a
[Lindelöf $\Sigma$-space](../properties/lindelof-sigma.md)
and $Y$ is second countable, regular and Hausdorff.

For all but countably many sites $x$, whenever $f(m)\in F_x$
and $q\in F_x$ there is some $m'$ with
$f(m')=q$ and $g(m')=g(m)$. Thus each label seen on such a fibre
occurs on the whole fibre.

## Proof

Take a cover of $M$ by compact sets and a countable family
$\mathcal N$ as in the definition of a Lindelöf $\Sigma$-space.
For $A\in\mathcal N$ and $W$ in a countable
basis of $Y$, let $S(A,W)$ be the set of sites whose fibres meet
$f[A\cap g^{-1}(W)]$. Exclude the sites in
$$
S(A,W)\setminus\operatorname{int}_{\mathbb R}\overline{S(A,W)}
$$
for every pair $(A,W)$. This excludes countably many sites.

Write $H=(f,g)$. For the remaining $x$ and $m,q$ as in the
statement, take any $A\in\mathcal N$ containing $m$.
Given a basic neighbourhood $W$ of $g(m)$ we have
$x\in\operatorname{int}_{\mathbb R}\overline{S(A,W)}$.
By [saturation](resolved-prism-saturation.md),
$q\in\overline{f[A\cap g^{-1}(W)]}$. Varying $W$ gives
$(q,g(m))\in\overline{H[A]}$.

Take a compact cover member $K$ containing $m$. If
$(q,g(m))\notin H[K]$, this point has a closed neighbourhood $V$
disjoint from the compact set $H[K]$. The network gives $A$ with
$K\subseteq A\subseteq H^{-1}[V^c]$. This contradicts
$(q,g(m))\in\overline{H[A]}$. Thus some $m'\in K$ has the
required values. $\blacksquare$
