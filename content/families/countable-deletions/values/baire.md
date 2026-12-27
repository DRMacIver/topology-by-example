---
property: baire
value: true
when: [t1, baire, hereditarily-lindelof, crowded]
status: lean
lean: TopologyByExample.CountableDeletion.baire
---
Let $U_n$ be dense open subsets of $X'$, and $U$ a nonempty open subset.
Write them as [differences](../results/open-difference.md)
$U_n=V_n\setminus C_n$ and $U=V\setminus C$ with $V_n,V$ open in $X$
and $C_n,C$ countable. Every $V_n$ is dense in $X$, since each nonempty
open set in $X$ is open in $X'$ and meets $U_n$.

Singletons are closed in $X$ with empty interior. By the Baire property
of $X$, the intersection of the $V_n$ with all the complements of the
singletons in $C\cup\bigcup_n C_n$ meets $V$. Any point of this
intersection in $V$ belongs to $U\cap\bigcap_n U_n$. $\blacksquare$
