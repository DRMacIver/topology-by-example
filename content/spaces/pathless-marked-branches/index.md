---
name: Pathless arrays with marked branches
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MarkedBranches.Circles
  module: TopologyByExample.Spaces.MarkedExamples
forms:
  subject: the space of pathless arrays with marked branches
---
## Definition

Let $X$ be the [pathless circle limit](../pathless-circle-limit/index.md) with two distinct points $p,q$.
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
