---
property: semiregular
value: true
status: lean
lean: TopologyByExample.Alpha.PolarGap.semiregular
lean_proof: TopologyByExample.Alpha.PolarGap.semiregular G
---
The isolated singletons are closed since both polars contain all
finite sets. Let $W$ be open and contain $p$. Intersect it with
the basic neighbourhood of $p$ omitting $q$ and $A_1$, which is
allowed since [$A_1\in J$](../results/polars.md). Call this open
intersection $U$.

The closure of $U$ adds no isolated points. In particular it misses
$A_1$. Every neighbourhood of $q$ meets $A_1$ since $A_1$ is
infinite by strict increase and belongs to $J=I^\perp$. Hence
$q$ lies outside the interior of $\overline U$ and $U$ is
[regular open](../../../properties/semiregular.md).

At $q$ use the basic neighbourhood omitting $p$ and $B_1$. This
time $B_1\in I=J^\perp$ is infinite, so every neighbourhood of $p$
meets $B_1$. The resulting intersection is again regular open.
$\blacksquare$
