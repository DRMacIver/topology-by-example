---
name: 'Lifting open families to a measure refinement'
kind: general
concerns:
  properties: [hurewicz, hereditarily-separable]
  operators: [product]
status: lean
lean: TopologyByExample.DensityPowers.lift_open
---
## Statement

Fix the [point ultrafilters](measure-traces-density.md) $p_y$ on
$\mathbb R$. Suppose $e:X\to\mathbb R$ satisfies the following
neighbourhood condition. Whenever $x\in U$ and $U$ is open in $X$,
some ordinary open $V\subseteq\mathbb R$ satisfies
$$
V\in p_{e(x)},\qquad e^{-1}(\overline V)\subseteq U.
$$

Let $I$ be an open interval of finite length containing $e(X)$.
Then every open set of $X^m$ is the preimage under $e^m$ of an
open set in the $m$th power of the
[measure refinement](measure-traces-closures.md) of $I$.

## Proof

All points of $I$ belong to the refinement, since $I$ itself is
a neighbourhood of each of them. For $x\in U$ as above, the trace
$V^*=\{y\in I:V\in p_y\}$ contains $e(x)$. Each $p_y$ converges
to $y$, so $V^*\subseteq\overline V$ and
$e^{-1}(V^*)\subseteq U$.

In a finite power, take an open rectangle about each point of the
given open set and contained in it. Apply this argument in each
coordinate and take the union of the resulting rectangles of traces.
The preimage is the prescribed open set. $\blacksquare$
