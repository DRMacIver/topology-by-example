---
name: Convergent columns with a punctured remainder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PuncturedColumns.Point
  module: TopologyByExample.Spaces.PuncturedColumns
forms:
  subject: the space of convergent columns with a punctured remainder
---
## Definition

Fix a free ultrafilter $p$ on $\mathbb N$. Start with isolated points
$(n,k)$ for $n,k\in\mathbb N$ and add a point $e_n$ at the end of
each column. Neighbourhoods of $e_n$ have a base consisting of $e_n$
together with a tail of its column.

Add a point $a_q$ for each $q\ne p$ in the
[Stone–Čech remainder of the natural numbers](../stone-cech-remainder/index.md).
For $A\subseteq\mathbb N$ put
$$
U_A=(A\times\mathbb N)\cup\{a_q:A\in q\}.
$$
The sets $U_A$ for $A\in q$ form a neighbourhood base at $a_q$.
In particular, each of these neighbourhoods misses all the column
ends. The subspace of the $a_q$ is the remainder with $p$ deleted.

## Description

The isolated points provide a [countable dense set](separable.md)
on which [every sequence has a cluster point in the space](countably-pracompact.md).
The omitted ultrafilter plays two different roles. A sequence in the
punctured remainder cannot have $p$ as its only cluster point, which
gives [countable extent](countable-extent.md). The sets $U_A$ for
$A\notin p$, together with the columns including their ends, give
an open cover witnessing the
[failure of star-compactness](star-compact.md).
