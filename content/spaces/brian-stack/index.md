---
name: Brian's stack of Bernstein sets
cross_ids:
  pi-base: S000171
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BrianStack.Space
  module: TopologyByExample.Spaces.General.Bundle06
references:
  - {source: pi-base, locator: S000171}
forms:
  subject: Brian's stack of Bernstein sets
---
## Definition

A *Bernstein set* in $\mathbb{R}$ is a set which, like its complement, meets
every uncountable closed subset of the usual real line. Partition $\mathbb{R}$
into Bernstein sets $X_n$ for $n \in \mathbb{N}$, starting with $X_0$.

In **Brian's stack of Bernstein sets**, a neighbourhood base at $x \in X_n$
consists of the sets
$$
B(x,U)=\{x\}\cup\left(U\cap\bigcup_{i<n} X_i\right),
$$
where $U$ ranges over Euclidean open neighbourhoods of $x$. Intersecting two
such sets at $x$ amounts to intersecting their Euclidean neighbourhoods.
If $y \in B(x,U)$ differs from $x$, then $y$ lies on a lower level and
$B(y,U)\subseteq B(x,U)$.

To obtain the partition, enumerate the pairs $(F,n)$ of an uncountable closed
set and a natural number in order type the initial ordinal of cardinality
$\mathfrak{c}$. There are at most $\mathfrak{c}$ closed sets because the line has
a countable base, and the closed rays alone give $\mathfrak{c}$ uncountable ones.
At stage $(F,n)$ place a previously unused point of $F$ in $X_n$. This is possible
since $F$ contains a copy of the Cantor set and fewer than $\mathfrak{c}$ points
have been used. Assign all remaining points to $X_0$. Every level meets every
uncountable closed set, as does its complement.

## Description

The stack is [Lindelöf](lindelof.md), [first countable](first-countable.md) and
[scattered](scattered.md), yet has [cardinality $\mathfrak{c}$](cardinality-c.md).
