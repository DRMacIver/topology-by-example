---
name: 'Binary choices along countably many rows'
order: 6
status: lean
lean: TopologyByExample.SplitSequences.Data.binary_injective
---
## Statement

For a sequence of distinct rows $x_i$, each
$b\in\{0,1\}^{\mathbb N}$ gives a direction
$$
 d_b=\{(x_i,i+b(i)):i\in\mathbb N\},
$$
and different sequences give different directions.

## Proof

There is one pair per chosen row, and a level below $k$
can only arise at an index $i<k$. The level used in row $x_i$
determines the bit $b(i)$, so the sequence can be recovered. $\blacksquare$
