---
name: A continuous countable-to-one map to Cantor space
order: 2
status: lean
lean: TopologyByExample.MarkedBalogh.projection
---
## Statement

The [marked Balogh space](../index.md) admits a continuous map to
$\{0,1\}^{\mathbb N}$ with countable fibres.

## Proof

Send $(a,n)$ to the characteristic function of $\mathbb N\setminus a$.
Each fibre consists of the countably many points over one $a$.
For each coordinate $i$ the predicate $C_i$ is fixed by $d$.
Thus $\{b:b\in C_i\iff a\in C_i\}$ belongs to $\mathcal F_a$, so
the inverse image of either value of that coordinate is open.
$\blacksquare$
