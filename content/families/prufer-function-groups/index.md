---
name: Pointwise function groups on Prüfer surfaces
aliases: ['Prüfer function groups', '$C_p(P_A)$']
parameters: 'a set $A\subseteq\mathbb R$ of centres'
conditions:
  - id: countable
    statement: '$A$ is countable'
    lean: '(A.Countable)'
  - id: uncountable
    statement: '$A$ is uncountable'
    lean: '¬ A.Countable'
  - id: first
    statement: '$|A|=\aleph_1$'
    lean: '#A = ℵ₁'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.PrueferFunction.first_uncountable A h_first'
  - id: continuum
    statement: '$|A|=\mathfrak c$'
    lean: '#A = 𝔠'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.PrueferFunction.continuum_uncountable A h_continuum'
  - id: large
    statement: '$A$ contains a compact set of cardinality $\mathfrak c$'
    lean: '(TopologyByExample.PrueferFunction.Large A)'
    implies: [continuum]
    implies_proof: 'TopologyByExample.PrueferFunction.large_size A h_large'
lean:
  binders: '(A : Set ℝ)'
  space: 'TopologyByExample.PrueferFunction.Space A'
  module: TopologyByExample.Spaces.PrueferFunctionExamples
forms:
  subject: 'a pointwise function group on a Prüfer surface'
references:
  - source: baillif-2025-non-metrizable-manifolds
    locator: '§5, pp. 315–316'
    note: 'The partially Prüferised half-plane, with the coordinate axes interchanged.'
  - source: qagt-v35n1-p1-tkachuk
    locator: 'Theorem 6.5 and Problem 57, p. 31'
    note: 'The concentration criterion for domains with Lindelöf finite powers, and the question of a general criterion.'
---
## Definition

For $A\subseteq\mathbb R$ let $P_A$ be the
[partially Prüferised half-plane](../prufer-surfaces/index.md).
It contains the upper half-plane $H=\{(x,t):t>0\}$ and a line
of points $[a,s]$, $s\in\mathbb R$, over every $a\in A$.
The chart at $a$ sends $(s,t)$ to $(a+st,t)$ for $t>0$
and $(s,0)$ to $[a,s]$.

The **pointwise function group** $G_A=C_p(P_A,\mathbb R)$ consists
of all continuous real functions on $P_A$, with
[pointwise addition](values/group.md) and the subspace topology
from $\mathbb R^{P_A}$. A basic neighbourhood specifies open
conditions on the values at finitely many points of $P_A$.

## Description

Every $G_A$ is [realcompact](values/realcompact.md),
[meagre](values/meagre.md) and [nonsequential](values/not-sequential.md).
Its [weight and $\pi$-character](results/weights.md) are
$\mathfrak c$. Its [density, tightness and spread](results/invariants.md)
are $\max(\aleph_0,|A|)$.

There is a [point-countable $\pi$-base](results/pi-base.md)
exactly when $|A|=\mathfrak c$. The key is that a continuous
function can [distinguish the vertical and unit slopes](results/crossings.md)
at only countably many centres. With
[$\aleph_1$ centres](../../spaces/prufer-function-first/index.md)
the criterion is equivalent to the continuum hypothesis.
With [all centres](../../spaces/prufer-function-large/index.md)
it holds even though [concentration around finite diagonals](results/concentration.md)
cannot account for it.

[Countably many centres](../../spaces/prufer-function-countable/index.md)
give a countable network. A compact set of $\mathfrak c$ centres
instead gives [a closed discrete family of peak functions](results/closed-peaks.md),
ruling out [normality](values/not-normal.md) and
[countable paracompactness](values/not-countably-paracompact.md).
