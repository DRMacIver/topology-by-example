---
name: 'Condensation along almost every exceptional fibre'
kind: general
concerns:
  properties: [locally-second-countable, second-countable, first-countable]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.condensation
---
## Statement

Let $E\subseteq[-1,1]$ satisfy the
[Luzin condition](luzin-resolution-sites.md). In the
[resolved prism](resolved-prism.md) call $p$ a *condensation
point* of the family of exceptional fibres if every neighbourhood
of $p$ meets uncountably many of them. Then all but countably
many exceptional fibres consist entirely of condensation points.

## Proof

Let $C$ be the union of all countable members of a countable
basis for $E$. Each neighbourhood in $E$ of a site in
$E\setminus C$ is uncountable. Hence for every countable
$D\subseteq E$,
$$
\overline{E\setminus C}\subseteq\overline{E\setminus D}
$$
in the real line.

The Luzin condition implies that all but countably many $x\in E$
lie in $\operatorname{int}_{\mathbb R}\overline{E\setminus C}$.
For any such $x$ and any countable $D$, the
[saturation lemma](resolved-prism-saturation.md) therefore gives
$$
F_x\subseteq\overline{\bigcup_{y\in E\setminus D} F_y}.
$$
Thus every neighbourhood of every point of $F_x$ meets a fibre
outside any prescribed countable list. $\blacksquare$
