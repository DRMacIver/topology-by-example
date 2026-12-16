---
name: Evaluation levels on the countable ordinals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.EvaluationLevels.Space
  module: TopologyByExample.Spaces.EvaluationLevels
forms:
  subject: the space of evaluation levels
---
## Definition

Let $Y=V^{V^{\mathbb N}}$ be the
[evaluation power](../evaluation-power/index.md) of the compactified
rationals, with evaluation points $e_n(g)=g(n)$. Take
$X=\omega_1\times Y$ as a set, writing $Y_\alpha=\{\alpha\}\times Y$
for level $\alpha$.

For each nonzero limit ordinal $\lambda<\omega_1$ choose a strictly
increasing ladder $L_\lambda:\mathbb N\to\lambda$ cofinal in $\lambda$.
Such a ladder exists since $\lambda$ is countable. For $\alpha<\lambda$
put
$$
i_\lambda(\alpha)=\min\{n:\alpha\le L_\lambda(n)\}.
$$

Declare $U\subseteq X$ open when all three conditions hold.

* The trace on each level is open in $Y$.
* If $(\lambda,y)\in U$ for a nonzero limit $\lambda$, there are
  $\beta<\lambda$ and a neighbourhood $W$ of $y$ in $Y$ such that
  $Y_\alpha\subseteq U$ whenever $\beta<\alpha<\lambda$ and
  $e_{i_\lambda(\alpha)}\in W$.
* If $U$ is nonempty, it contains all sufficiently high levels.

These conditions are preserved by unions and finite intersections.
For intersections use the larger of the two bounds and intersect
the neighbourhoods.

## Description

The space is [compact](compact.md) and [weak Hausdorff](weak-hausdorff.md).
Every continuous image of a compact Hausdorff space meets
[only finitely many levels](results/finite-levels.md), although
all final segments of levels are [compact](results/compact-tails.md).
Those segments witness [failure of well-filteredness](well-filtered.md).
