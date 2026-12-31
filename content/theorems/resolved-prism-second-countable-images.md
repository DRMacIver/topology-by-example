---
name: 'Images of spaces with a countable network meet only countably many exceptional fibres'
kind: general
concerns:
  properties: [countable-network, second-countable]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.network_sites
---
## Statement

Assume the [Luzin condition](luzin-resolution-sites.md) on $E$.
For any continuous $f:M\to X_E$ from a space with a
[countable network](../properties/countable-network.md) to the
[resolved prism](resolved-prism.md), only countably many exceptional
fibres meet $f[M]$. In particular the conclusion holds for every
[second countable](../properties/second-countable.md) domain.

## Proof

Let $\mathcal N$ be a countable network in $M$. For $A\in\mathcal N$
write $S_A=\{x\in E:f[A]\cap F_x\ne\varnothing\}$. The Luzin
condition makes
$$
D=\bigcup_{A\in\mathcal N}
    \left(S_A\setminus\operatorname{int}_{\mathbb R}\overline{S_A}\right)
$$
countable.

Suppose $f(m)\in F_x$. Choose $q\in F_x$ different from $f(m)$
and a closed neighbourhood $K$ of $f(m)$ missing $q$. Take
$A\in\mathcal N$ with $m\in A\subseteq f^{-1}[\operatorname{int}K]$.
Then $x\in S_A$. If $x$ were interior to $\overline{S_A}$,
[fibre saturation](resolved-prism-saturation.md) would give
$q\in\overline{f[A]}\subseteq K$. Hence $x\in D$. $\blacksquare$
