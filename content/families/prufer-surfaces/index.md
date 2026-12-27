---
name: Partially Prüferised half-planes
aliases: [Prüfer surfaces with boundary]
parameters: 'a set $A\subseteq\mathbb R$ of centres'
conditions:
  - id: countable
    statement: '$A$ is countable'
    lean: '(A.Countable)'
    implies: [lambda]
    implies_proof: 'TopologyByExample.Pruefer.lambda_of_countable h_countable'
  - id: uncountable
    statement: '$A$ is uncountable'
    lean: '¬A.Countable'
  - id: lambda
    statement: '$A$ is a $\lambda$-set'
    lean: '(TopologyByExample.Pruefer.Lambda A)'
  - id: not-lambda
    statement: '$A$ is not a $\lambda$-set'
    lean: '¬TopologyByExample.Pruefer.Lambda A'
    implies: [uncountable]
    implies_proof: 'mt TopologyByExample.Pruefer.lambda_of_countable h_not_lambda'
  - id: continuum
    statement: '$|A|=\mathfrak c$'
    lean: '#A = 𝔠'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.Pruefer.uncountable_of_continuum h_continuum'
  - id: bounding
    statement: '$|A|=\mathfrak b$'
    lean: '#A = TopologyByExample.CardinalCharacteristics.boundingNumber'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.Pruefer.uncountable_of_bounding h_bounding'
lean:
  binders: '(A : Set ℝ)'
  space: TopologyByExample.Pruefer.Space A
  module: TopologyByExample.Spaces.PrueferExamples
references:
  - source: baillif-2025-non-metrizable-manifolds
    locator: '§5, pp. 315–316'
    note: 'The construction with a prescribed set of centres, with the axes interchanged.'
forms:
  subject: a partially Prüferised half-plane
---
## Definition

Let $A\subseteq\mathbb R$. In the
[Prüfer half-plane](../../spaces/prufer-half-plane/index.md) retain
the open upper half-plane $H=\{(x,y):y>0\}$ and the lines
$L_a=\{[a,s]:s\in\mathbb R\}$ for $a\in A$. The resulting open subspace
$$
P_A=H\cup\bigcup_{a\in A}L_a
$$
is the **partially Prüferised half-plane**, or *Prüfer surface*, with
set of centres $A$. For $A=\mathbb R$ it is the whole Prüfer half-plane.
For each $a\in A$ the map
$$
\varphi_a(s,y)=
\begin{cases}
(a+sy,y)&y>0,\\
[a,s]&y=0
\end{cases}
$$
is a homeomorphism from $\mathbb R\times[0,\infty)$ onto the open set
$H\cup L_a$. Thus $s$ records a direction of approach to $(a,0)$ from
above. The topology on $H$ is Euclidean, even for $A=\varnothing$.

Call $A$ a *$\lambda$-set* if every countable subset of $A$ is a
$G_\delta$ relative to $A$ in its usual topology.

## Description

The surface is [contractible](values/contractible.md),
[separable](values/separable.md) and a [Moore space](values/moore-space.md).
It is [metrizable](results/metrizability.md),
[normal](results/normality.md) or
[countably paracompact](results/countable-paracompactness.md)
exactly when $A$ is countable.
[Pseudonormality](results/pseudonormality.md) only requires $A$ to be
a $\lambda$-set. The reason is that the lines over a set of centres
can be [separated](results/separating-lines.md) from the remaining
lines exactly when the two sets of centres are relatively $G_\delta$.

[Graph codes of a bounding scale](../../theorems/prufer-scale-centres.md)
give an uncountable $\lambda$-set. Its
[surface](../../spaces/prufer-surface-lambda/index.md) is a
[locally compact, locally connected, pseudonormal Moore space which is not metrizable](../../theorems/prufer-moore-counterexample.md).
Taking the [entire Cantor set](../../spaces/prufer-surface-nonlambda/index.md)
as centres gives a surface which [fails pseudonormality](values/not-pseudonormal.md).
