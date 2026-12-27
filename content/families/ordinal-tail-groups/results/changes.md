---
name: 'The homomorphism of adjacent changes'
order: 14
status: lean
lean: TopologyByExample.OrdinalTail.changes
---
## Statement

Let $J$ consist of the nonmaximal elements of $I$ and write
$i^+$ for the successor of $i\in J$. The map
$$
x\longmapsto \{i\in J:x(i)\ne x(i^+)\}
$$
is a continuous homomorphism of $G$ onto the
[Leptin group](../../../families/leptin-powers/index.md)
of finite subsets of $J$ with countable tests.

## Proof

A tail $t_a$ changes between $i$ and $i^+$ exactly when $i^+=a$.
Thus each generator has at most one change, and $t_{i^+}$ gives
the singleton $\{i\}$. Addition takes the symmetric difference
of the sets of changes. This proves finiteness and surjectivity.
A countable test on the changes reads only countably many pairs
of coordinates in $I$. $\blacksquare$
