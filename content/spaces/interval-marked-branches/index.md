---
name: Interval arrays with marked branches
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MarkedBranches.Intervals
  module: TopologyByExample.Spaces.MarkedExamples
forms:
  subject: the space of interval arrays with marked branches
---
## Definition

Let $X$ be the [unit interval](../unit-interval/index.md) with $p=0$ and $q=1$.
Write $C$ for the binary sequences. Fix an enumeration of all finite
binary strings, and write $k(f,n)$ for the index of the first $n$
bits of $f\in C$.

Take pairs $(u,v)$ consisting of an array $u:\mathbb N^2\to X$
and marks $v:C\to X$, with the product subspace topology.
Require a finite bound, depending on the pair, on the number of entries
different from $p$ in each row of $u$. A branch $f$ may carry a mark
$v(f)\ne p$ only if $u(n,k(f,n))=q$ for every $n$.

## Description

The space is [first countable](first-countable.md) and
[σ-compact](sigma-compact.md). It has the
[countable chain condition](countable-chain-condition.md) but
[fails to be separable](separable.md).
