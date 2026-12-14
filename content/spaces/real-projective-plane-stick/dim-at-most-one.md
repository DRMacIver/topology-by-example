---
value: false
status: lean
lean: TopologyByExample.RP2Stick.dimension
---
Write $Y$ for the space and $P$ for the real projective plane in it, a closed
subspace. The [real projective plane does not have covering dimension at most one](../real-projective-plane/dim-at-most-one.md),
so it suffices to show that if $Y$ had dimension at most one, so would $P$. Let
$U_1, \dots, U_m$ be a finite open cover of $P$, and choose open sets $W_i$ of $Y$ with
$W_i \cap P = U_i$. Then $W_1, \dots, W_m, Y \setminus P$ is a finite open cover of $Y$,
so it has an open cover $V_1, \dots, V_{m+1}$ with $V_i \subseteq W_i$ for $i \le m$ and
$V_{m+1} \subseteq Y \setminus P$, in which every point lies in at most two members.
The sets $V_i \cap P$, $i \le m$, are open in $P$, satisfy $V_i \cap P \subseteq U_i$ and
cover $P$, since $V_{m+1}$ misses $P$, and every point of $P$ lies in at most two of them.
$\blacksquare$
