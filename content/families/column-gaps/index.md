---
name: Two-sided gap spaces with column limits
aliases: [gap spaces with convergent columns]
parameters: 'a two-sided gap on $\mathbb N\times\mathbb N$ with each layer finite in every column'
conditions:
  - id: bounded
    statement: 'the layer increments admit a common cutoff'
    lean: '(C.Bounded)'
  - id: partitions
    statement: 'the two layers at each positive index partition the region below the corresponding scale function'
    lean: '(C.Partitions)'
  - id: infinite-bottom
    statement: '$A_0$ is infinite'
    lean: '(C.gap.layer false ⊥).Infinite'
  - id: empty-bottom
    statement: 'both initial layers are empty'
    lean: '∀ s, C.gap.layer s ⊥ = ∅'
  - id: covers
    statement: 'every infinite set of array points meets a column or a layer increment infinitely often'
    lean: '(C.Covers)'
lean:
  binders: '(C : TopologyByExample.ColumnGap.Data)'
  space: TopologyByExample.ColumnGap.Data.Space C
  module: TopologyByExample.Spaces.ColumnGapExamples
references:
  - source: bardyla-nyikos-zdomskyy-2025
    locator: 'Lemma 6.1, p. 15 of the preprint'
    note: 'the underlying two-sided topology before the addition of column limits'
forms:
  subject: a two-sided gap space with column limits
---
## Definition

Start with a [two-sided gap space](../two-sided-gaps/index.md), writing
its natural points as an array $\mathbb N\times\mathbb N$ by a fixed
bijection. The first coordinate is the column and the second the height.
Write $C_0(\alpha)=A_\alpha$ and $C_1(\alpha)=B_\alpha$ for its layers.
Require each layer to meet each column in a finite set.

Adjoin one point $t_n$ for each column $n$. Keep the original space $X$
open with its original topology. At $t_n$ use the neighbourhoods
$$
T(n,k)=\{t_n\}\cup\{(n,m):m\geq k\},\qquad k\in\mathbb N.
$$
Write $Y$ for the resulting space.

Call $C_s(\alpha)\setminus C_s(0)$ a *layer increment*. The increments
admit a *common cutoff* if there is a function $g:\mathbb N\to\mathbb N$
such that each increment contains only finitely many points $(n,m)$
with $m\geq g(n)$.

For the examples using a scale, fix a
[$\mathfrak b$-scale](../../theorems/bounding-scales.md)
$(f_\alpha)_{\alpha<\mathfrak b}$. Its first $\omega_1$ terms exist since
[the bounding number is uncountable](../../theorems/bounding-dominating-splitting-numbers.md).
The region below $f_\alpha$ includes its graph,
$$
R_\alpha=\{(n,m):m\leq f_\alpha(n)\}.
$$

## Description

The column limits form a [discrete set](results/limits.md) whose
complement is the [open subspace $X$](results/open.md).
Hence $Y$ is [not countably compact](values/not-countably-compact.md).
Nevertheless $Y$ has [countable extent](values/countable-extent.md),
and it can be [pseudocompact](results/existence.md) exactly when
[the bounding number is $\aleph_1$](../../axioms/bounding-number-aleph-one.md).

Two tests on the array distinguish the examples.
[Pseudocompactness](results/coverage.md) holds if and only if every
infinite set of array points meets a column or a layer increment in
infinitely many points. [Pseudonormality](results/cutoff.md) and
[countable paracompactness](results/paracompact.md)
are both equivalent to the existence of a common cutoff. If the layers
partition the [regions below a scale](results/partition.md) at every
positive index and the two initial layers are empty, then
[pseudocompactness](results/scale.md) and
[pseudonormality](results/scale-cutoff.md) hold under opposite assumptions
on the bounding number.
