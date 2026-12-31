---
name: 'Hereditary separability of a prism resolved at Luzin sites'
kind: general
concerns:
  properties: [hereditarily-separable, second-countable]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.hereditarilySeparable
references:
- {source: kunen-2008-locally-connected-hl, locator: "Section 2, Theorem 2.5, p. 3", note: "the corresponding result for Filippov’s space, where points are replaced by spheres"}
---
## Statement

If $E$ satisfies the [Luzin condition](luzin-resolution-sites.md),
the [resolved prism](resolved-prism.md) $X_E$ is
[hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Fix $K\subseteq X_E$ and let $S=\{x\in E:K\cap F_x\ne\varnothing\}$.
Choose a countable dense $D\subseteq S$. For each $x\in D$ select
a point of $K\cap F_x$ and let $A$ be the set of selected points.

Since $\overline D=\overline S$ in the line,
[fibre saturation](resolved-prism-saturation.md) puts
$F_x\subseteq\overline A$ whenever
$x\in S\cap\operatorname{int}\overline S$.
The Luzin condition leaves just countably many sites at which
$K\setminus\overline A$ can meet a fibre. This remainder is
[second countable](resolved-prism-countable-coordinates.md).
Adjoin a countable dense subset of it to $A$. The result is
countable and dense in $K$. $\blacksquare$
