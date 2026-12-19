---
name: Real functions on a free ultrafilter in Cantor space
aliases: ['Pointwise convergence on a free ultrafilter']
construction:
  operator: pointwise-function-space
  args: [free-ultrafilter-in-cantor-space, real-line]
lean:
  type: TopologyByExample.PointwiseFunctionSpace (TopologyByExample.ReznichenkoUltrafilter.Space (Filter.hyperfilter ℕ)) ℝ
  module: TopologyByExample.Theorems.ReznichenkoUltrafilter
forms:
  subject: the real function space on the free ultrafilter in Cantor space
---
## Definition

Let $X$ be [a free ultrafilter in Cantor space](../free-ultrafilter-in-cantor-space/index.md).
Give the space $C_p(X)$ of continuous functions from $X$ to the
[real line](../real-line/index.md) the topology of pointwise convergence.
A basic neighbourhood restricts the values at finitely many members
of the ultrafilter to open intervals.

## Description

Since $X$ has a [countable base](../free-ultrafilter-in-cantor-space/second-countable.md),
it has a countable network. The real line is second countable, so
[$C_p(X)$ has a countable network](../../theorems/pointwise-function-space-countable-network.md)
as well. Yet already the functions
$f_i(x)=\mathbf 1_{\{i\notin x\}}$ witness failure of the
[Reznichenko property](reznichenko.md).
The same functions, viewed as taking their values in the discrete
space $\{0,1\}$, work in the corresponding
[Boolean function space](../cp-bool-free-ultrafilter-in-cantor-space/index.md).
