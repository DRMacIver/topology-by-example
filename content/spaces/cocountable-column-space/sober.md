---
value: false
status: lean
lean: TopologyByExample.CocountableColumnSpace.not_soberSpace
---
The subspace $F$ is closed because its complement $D$ does not meet $F$ and is therefore open. It is
nonempty ($0 \in F$) and preirreducible: if $U$ and $V$ are open sets meeting $F$, then
$(F \setminus U) \cup (F \setminus V)$ is countable, and since $F = \mathbb{R}$ is uncountable,
there exists $c \in F \cap U \cap V$. Since $Y$ is T₁ (every singleton is closed), the closure of
any singleton is a singleton, which cannot equal the uncountable set $F$. Thus $F$ is a closed
irreducible subset with no generic point, so $Y$ is not [sober](../../properties/sober.md).
$\blacksquare$
