---
name: 'Cardinality'
order: 6
status: lean
lean: TopologyByExample.PengWuPowers.cardinality_power
when: [power]
---
## Statement

For $n\geq0$ and $k>0$ the cardinality of $G_n^k$ is $\aleph_1$.

## Proof

There are $\aleph_1$ selected columns and only
[countably many coefficients](coefficients.md), hence at most
$\aleph_1$ finite sums. The first columns of different blocks are
distinct, since the later column is nonzero at its own row and the
earlier one vanishes there. Taking a positive finite power preserves
this infinite cardinality. $\blacksquare$
