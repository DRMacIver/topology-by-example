---
name: Branches with isolated leaves at each node
construction: base
lean:
  type: TopologyByExample.QuasiMoore.Space
  module: TopologyByExample.Theorems.QuasiMoore
forms:
  subject: the space of branches with isolated leaves at each node
---
## Definition

Take one point $a_f$ for each infinite sequence $f\in\mathbb N^{\mathbb N}$,
a point $b_s$ for each finite sequence $s$ of natural numbers, and points
$c_{s,j}$ for $j\in\mathbb N$ at each such node $s$. Write $f|i$ for the
initial segment of length $i$.

The leaves $c_{s,j}$ are isolated. At $b_s$ take the neighbourhoods
$$
B_n(b_s)=\{b_s\}\cup\{c_{s,j}:j\ge n\}.
$$
At a branch $a_f$ take
$$
B_n(a_f)=\{a_f\}\cup\{b_{f|i}:i\ge n\}
  \cup\{c_{f|i,j}:i\ge n,\ j\ge\max(n,f(i))\}.
$$
These sets decrease with $n$. Each node included in a branch neighbourhood
has a whole tail of its leaves there, so these prescriptions give an open basis.

## Description

The space is a [Moore space](moore-space.md) but is
[not quasi-metrizable](quasi-metrizable.md). The next entry of a branch
controls which leaves occur at each of its nodes. Choosing those entries
recursively defeats the triangle inequality for any proposed compatible
quasi-metric.
