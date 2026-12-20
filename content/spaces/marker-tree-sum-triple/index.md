---
name: "Tripled marked dispersion tree over the sum of finite sections"
aliases: []
construction: base
lean:
  type: "TopologyByExample.MarkedSheets.MarkerTripleSum"
  module: TopologyByExample.Spaces.MarkerTriple
---
## Definition

Let $Z$ be the [sum of finite-coordinate sections](../rsw-section-sum/index.md) of the Rubin–Schori–Walsh–Pol space. Form the railway tree $W$ over $Z$ used in the [rigid marked dispersion tree](../marker-tree-sum-rigid/index.md). Write $L$ for its ambient $\ell^1$ space. Use the maximum norm on finite products of normed spaces. Put $I = \{0,1,2\}$ and, for $x\in W$ and $i\in I$, set
$$
 y=(x,i/3),\qquad t=(1+\lVert y\rVert)^{-1},\qquad
 q(x,i)=(t^2 y,t).
$$
The space is the subspace
$$
 X=\{p\}\cup q(W\times I)\subseteq (L\times\mathbb R)\times\mathbb R,
 \qquad p=(0,0).
$$
The three *sheets* are the images of $W\times\{i\}$. On $X\setminus\{p\}$ the coordinate $t$ is positive, so division of the first component by $t^2$ recovers $y$ continuously. Thus $q$ is a homeomorphism onto the puncture. Since $d(q(x,i),p)=t$, convergence to $p$ means that $\lVert x\rVert$ tends to infinity. Each sheet contains a closed copy of $Z$ at its root. Indeed the root is closed in $W$ and has norm less than $1$, so its image stays at distance at least $1/2$ from $p$.

## Description

This [separable](separable.md), [completely metrizable](completely-metrizable.md) space has a [dispersion point](has-dispersion-point.md) and the [fixed-point property](fixed-point-property.md). Its [homeomorphisms](results/sheet-action.md) permute the three points over each $x\in W$. The group is [uncountable](countable-homeomorphism-group.md) and [nonabelian](abelian-homeomorphism-group.md), with [exponent six](results/exponent.md). It is [countable-dimensional](countable-dimensional.md) and [infinite-dimensional](finite-dimensional.md).
