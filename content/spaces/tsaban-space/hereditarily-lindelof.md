---
value: true
status: lean
lean: TopologyByExample.TsabanSpace.hereditarilyLindelofSpace
lean_proof: TopologyByExample.TsabanSpace.hereditarilyLindelofSpace required_pos_ch
---
## Proof

By a standard criterion, a subspace of $2^{\omega_1}$ is hereditarily Lindelöf provided that, for
every pattern $b$ of positive length $m$ and every pairwise disjoint family $F$ of increasing
$m$-tuples, countably many of the cylinders $[b, s]$ with $s \in F$ cover the part of the subspace
lying in $\bigcup_{s \in F} [b, s]$. Given such a family, an approximation argument and the
enumeration of countable families give a countable stage $\alpha$ at which the open set
$O_\alpha$ is formed from a countable subfamily of $F$. Every point of $X$ then either lies in
$O_\alpha$, and so in one of countably many cylinders from $F$, or is supported below $\alpha$;
the points supported below $\alpha$ form a second countable space, where countably many
cylinders from $F$ suffice as well. $\blacksquare$
