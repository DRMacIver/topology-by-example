---
name: 'The compactified branches of a generalised tower fail the full transversal dichotomy'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
  operators: [one-point-compactification]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Branch.not_full_generalizedTower
---
## Statement

Let $X\subseteq\mathbb N^{\mathbb N}$ be an
[$\aleph_1$-generalised tower](alpha-interval-lower.md).
In [Cantor space](../spaces/cantor-set/index.md) take the label set
$$
 Y=\{\mathbf 1_{x[\mathbb N]}\mid x\in X\}.
$$
The [one-point compactification](../operators/one-point-compactification.md)
$K(Y)$ of the [Ψ-space](../families/psi-spaces/index.md) of
the branches of $Y$ fails the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md).

## Proof

Index $X$ by its own elements. The tower is uncountable and
its strictly increasing functions omit intervals, so they are
[unbounded for eventual domination](alpha-interval-unbounded.md).
Interval omission also gives [eventually different choices](alpha-interval-choices.md)
from any sequence of infinite sets of natural numbers.

The [obstruction using words ending in a one](alpha-interval-rows.md)
therefore gives failure of the dichotomy at infinity. Since the
space property requires it at every point, $K(Y)$ fails it.
$\blacksquare$

Here every label has infinite support. For the effect on the
$\alpha$-properties of adjoining all finite supports, see the
[comparison of the two compactifications](alpha-branch-tower-transition.md).

In fact [the very same array](alpha-interval-intermediate.md)
works after adjoining any family of finite supports.
