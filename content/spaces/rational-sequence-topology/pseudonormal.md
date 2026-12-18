---
value: false
status: lean
lean: TopologyByExample.RationalSequence.not_pseudonormal
---
Let $D$ be a countable set of irrationals dense in the usual real line.
Both $D$ and the remaining irrationals are closed in the rational
sequence topology, since the [irrationals are closed and discrete](results/irrationals-closed-discrete.md).

Suppose $U$ is an open neighbourhood of $D$. Write
$r_k(x)=\lfloor 2^k x\rfloor/2^k$. For every $n$, the Euclidean interior
of
$$
\{x:\text{some } k\ge n \text{ has }r_k(x)\in U\}
$$
contains $D$. Indeed, each point of $D$ has a tail of its approximations
in $U$, and each $r_k$ is locally constant at irrational points.

These interiors are dense open sets in the usual real line. By the
Baire category theorem their intersection contains a point $x$ outside
the countable set $D\cup\mathbb Q$. Infinitely many terms of the
sequence approaching $x$ lie in $U$, so no neighbourhood of the
remaining irrationals can be disjoint from $U$. $\blacksquare$
