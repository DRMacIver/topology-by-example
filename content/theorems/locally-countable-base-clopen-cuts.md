---
name: Clopen cuts from a locally countable base
kind: general
concerns: {properties: [locally-countable-base, second-countable, functionally-countable, strongly-zero-dimensional]}
status: lean
lean: TopologyByExample.HasLocallyCountableBase.stronglyZeroDimensional
---
## Statement

Suppose $X$ has a [locally countable base](../properties/locally-countable-base.md)
and each [second countable](../properties/second-countable.md) open
subspace is [functionally countable](../properties/functionally-countable.md).
Then $X$ is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Choose a [base whose members each meet only countably many others](locally-countable-base-implies-sigma-discrete-base.md).
Each basic open set is second countable, by tracing the members it meets.
Join intersecting basic sets by edges. Each component of this graph
is countable, so the union of its members is functionally countable.
The nonempty unions give a partition of $X$ into open sets.

Let $f,g:X\to\mathbb R$ be continuous with disjoint zero sets.
Then the function
$$
u=\frac{|f|}{|f|+|g|}
$$
is continuous. On each part of the partition choose a number
$t\in(0,1)$ omitted by $u$ there. These choices define a locally
constant function $t$ on $X$. The set $\{u<t\}$ is open and has
open complement $\{u>t\}$. It contains the zeros of $f$ and
misses the zeros of $g$. $\blacksquare$
