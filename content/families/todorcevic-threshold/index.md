---
name: Todorčević spaces for consecutive powers
parameters: 'an integer $n\geq0$'
conditions:
  - {id: positive, statement: '$n>0$', lean: '0 < n'}
lean:
  binders: '(n : ℕ)'
  space: TopologyByExample.TodorcevicPairs.Threshold.Space n
  module: TopologyByExample.Spaces.TodorcevicPairs.Threshold
forms:
  subject: a Todorčević space for consecutive powers
references:
  - {source: todorcevic-1989-partition, locator: "Theorem 3.6, p. 31", note: 'The existence theorem for $n>1$.'}
  - {source: fontanella-velickovic-2011, locator: "Section 4, Theorems 13 and 14", note: 'Oscillation and matrix colourings on a scale.'}
---
## Definition

Fix an integer $n\geq0$. Let $\Gamma$ be the least ordinal of cardinality the [bounding number](../../theorems/bounding-dominating-splitting-numbers.md) $\mathfrak b$. Fix a [$\mathfrak b$-scale](../../theorems/bounding-scales.md) $(f_\alpha)_{\alpha<\Gamma}$ and its [matrix colouring](../../theorems/todorcevic-matrix-colouring.md) $c$ of distinct pairs of ranks by natural numbers. For $\alpha\ne\beta$ let
$$
 c_n(\alpha,\beta)=c(\alpha,\beta)\bmod(n+1).
$$

The points of $X_n$ are the pairs $(i,\alpha)$ with $0\leq i\leq n$ and $\alpha<\Gamma$. The first coordinate specifies a *sheet* and the second the *rank*. For each $\beta<\Gamma$ define a test $t_\beta$ with values in $\{0,1\}$ by
$$
 t_\beta(i,\alpha)=
 \begin{cases}
 0 & \alpha\ne\beta\ \text{and}\ c_n(\alpha,\beta)=i,\\
 1 & \text{otherwise}.
 \end{cases}
$$
Give $X_n$ the coarsest topology making the following maps continuous into the discrete natural numbers.

* The sheet map $(i,\alpha)\mapsto i$.
* The maps $(i,\alpha)\mapsto f_\alpha(k)$ for $k\in\mathbb N$.
* The tests $t_\beta$ for $\beta<\Gamma$.

Thus a basic neighbourhood of a point is given by requiring agreement with it on finitely many of these maps.

## Description

Each $X_n$ is [Hausdorff](values/t2.md) and [zero-dimensional](values/zero-dimensional.md), of [size $\mathfrak b$](results/cardinality.md). A space is *weakly separated* if each point can be assigned an open neighbourhood so that no two distinct points belong to one another's assigned neighbourhoods.

In $X_n^n$ [every weakly separated subspace has size less than $\mathfrak b$](results/small.md). In $X_n^{n+1}$ the tuples with one point from each sheet at a common rank form a [closed](results/diagonal-closed.md) [discrete](results/diagonal-discrete.md) subspace of [size $\mathfrak b$](results/diagonal-size.md). The change between consecutive powers comes from the [unused sheet](results/mutual-pair.md) in a tuple of length $n$.

At $n=0$ the space is [discrete](../../theorems/todorcevic-threshold-zero.md). For $n>0$ the [density](results/density.md) is strictly smaller than the [weight](results/weight.md), so $X_n$ is [nonmetrizable](values/metrizable.md) even though it is [submetrizable](values/submetrizable.md). All its [compact subsets are countable](results/compact-subsets.md).
