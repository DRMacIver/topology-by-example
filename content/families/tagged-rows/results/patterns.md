---
name: 'Countably many patterns on any countable test'
order: 7
status: lean
lean: TopologyByExample.TaggedRows.Data.small
---
## Statement

For every countable set $K$ of coordinates,
$\{x\cap K:x\in G\}$ is countable.

## Proof

For $b<\omega_2$ write $p_b(x)=x\cap b$, retaining only
ordinary coordinates below $b$. This belongs to the
[Lindelöf subgroup](levels.md) $L_b$, since the operation
commutes with symmetric difference and cuts each generator
at or below $b$.

Take $b$ strictly above all ordinary coordinates of $K$.
The ordinary part of each pattern is realised by $p_b(x)$.
The classes of agreement on $K$ are open and disjoint, so
only countably many meet $L_b$. The tags of $x$ contribute
a [finite subset](tags.md) of the countable set of tested
tags. There are only countably many possibilities for the
two parts together. $\blacksquare$
