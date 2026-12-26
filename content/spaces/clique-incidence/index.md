---
name: The clique incidence space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ScottCliqueIncidence
  module: TopologyByExample.Spaces.ScottCliqueIncidence
forms:
  subject: the clique incidence space
---
## Definition

Write $I=\{0,1\}^{\mathbb N}$ and give $I$ two orders, the lexicographic
order $<$ with $0<1$ and a fixed well-order $\prec$. A *clique* is a
subset $C$ of $I$ on which the two orders agree. The empty set is allowed.

The test space $S$ consists of all pairs $(w,C)$ with $w$ a finite
binary word and $C$ a clique. Give it the basis
$$
[w;F]=\{(w,C)\in S:F\subseteq C\},\qquad F\subseteq I\text{ finite}.
$$
Write $i\upharpoonright k$ for the initial word of length $k$ of $i$. In the
[incidence space construction](../../theorems/scott-incidence-spaces.md)
use the open sets
$$
P_{i,n}=\bigcup_{k\ge n}[i\upharpoonright k;\{i\}].
$$
These decrease as $n$ increases. A test $(w,C)$ belongs to none of
the sets $P_{i,n}$ once $n$ exceeds the length of $w$.

Explicitly, adjoin to $S$ a root $b$, a foot $d_i$ and a tip $q_i$ for
each $i\in I$, and points $z_{i,n}$ for $i\in I$ and $n\in\mathbb N$.
The tests form an open subspace. The least open neighbourhood of $b$
is the complement of the set of feet. Put
$$
U_{i,n}=\{z_{i,k}:k\ge n\}\cup\{q_i\}\cup P_{i,n}.
$$
This is the least open neighbourhood of $z_{i,n}$. At $q_i$ take the
sets $U_{i,n}$ as a neighbourhood basis, and at $d_i$ take the sets
$\{d_i\}\cup U_{i,n}$.

## Description

Each clique is [countable](meta-lindelof.md), but every uncountable
set of labels contains an [infinite clique](metacompact.md). These two
facts explain why the space is [meta-Lindelöf](meta-lindelof.md)
and fails [metacompactness](metacompact.md), respectively. It is
also [submetacompact](submetacompact.md).

The space is [sober](sober.md) and [coherent](coherent.md). Its
[Scott topology](scott.md) has a [basis of compact open sets](compact-open-basis.md).
