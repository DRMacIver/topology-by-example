---
name: A single deletion for each open set
order: 1
when: [hereditarily-lindelof]
status: lean
lean: TopologyByExample.CountableDeletion.open_difference
---
## Statement

If $X$ is [hereditarily Lindelöf](../../../properties/hereditarily-lindelof.md),
each open subset of $X'$ is $V\setminus C$ for some open set $V$ of $X$
and some countable set $C$.

## Proof

Let $U$ be open in $X'$. For each $x\in U$ take an open neighbourhood
$V_x$ in $X$ with $V_x\setminus U$ countable. Their union $V$ contains $U$.
It is Lindelöf in the original topology, so countably many $V_x$ have union
$V$. Thus $C=V\setminus U$ is a countable union of countable sets, and
$U=V\setminus C$. $\blacksquare$
