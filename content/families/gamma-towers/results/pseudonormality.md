---
name: 'Separation in every subspace'
order: 6
status: lean
lean: TopologyByExample.GammaTowers.Chain.hereditarily_pseudonormal
---
## Statement

Every subspace of $X(C)$ is [pseudonormal](../../../properties/pseudonormal.md).

## Proof

Let $F,H$ be disjoint closed sets in a subspace $Y$, with $F$
countable. Bound all the ordinals in $F$ by some countable
ordinal $a$. Intersect the [compact open lift](lifts.md)
of $[0,a]$ with $Y$ to obtain a countable clopen subset $W$
of $Y$. It is regular and Lindelöf, hence normal. Separate
$F\cap W$ and $H\cap W$ inside $W$. Outside $W$, the set
$F\setminus W$ consists of isolated integers, so it and its
relative complement are open. Combining the neighbourhoods
gives the required separation. $\blacksquare$
