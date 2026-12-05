---
name: No countable clopen refinement family in the puncture
status: lean
lean: TopologyByExample.ClopenDispersionTree.puncture_no_countable_clopen_pi_base
---
## Statement

For every sequence $(H_n)$ of nonempty clopen subsets of
$X\setminus\{a\}$, there is a nonempty clopen subset $U$ such that
$H_n\not\subseteq U$ for every $n$.

## Proof

Work in $Y=T\setminus S_T$, which is homeomorphic to the puncture.
Removing the upper ports $S$ from one seed preserves its compact
section and its binary reflection onto $C$. The upper ports lie over
exceptional boundary coordinates, outside every completed band and
above the section. Their removal preserves the generic fibres and
every retained jump midpoint used in the
[crossing proof](../../compact-clopen-transversal/results/compact-transversal.md).
The generic points remain dense in the open subspace $Z\setminus S$,
so the same factorization proof applies there.
Every nonempty clopen in a surviving seed therefore meets a child port,
because the child-port coordinates are dense in $C$.

A nonempty clopen of $Y$ consequently meets pieces of arbitrarily large
depth: meeting one piece gives a child port in that clopen, and hence a
point in the child piece. For each $n$, choose a piece $Z_{s_n}$ of depth
at least $n+1$ meeting $H_n$, and then a child port in its intersection
with $H_n$. Its Cantor coordinate differs from $p(r)$. Choose a clopen
subset $V_n$ of $C$ containing that coordinate and omitting $p(r)$.

Retract $T$ to $Z_{s_n}$ and then project to $C$. The inverse image of
$V_n$, restricted to $Y$ and intersected with $H_n$, is a nonempty
clopen $W_n\subseteq H_n$. Every shallower piece retracts to the root
of $Z_{s_n}$, so $W_n$ misses every piece of depth at most $n$.

The surviving pieces form a locally finite closed cover. Near any
point, only finitely many of their depths occur. Thus only finitely
many $W_n$ meet a sufficiently small neighbourhood of that point.
The union $\bigcup_n W_n$ is clopen and misses the global root.
Its complement $U$ is nonempty, and each $H_n$ meets $W_n$, so
$H_n\not\subseteq U$. $\blacksquare$
