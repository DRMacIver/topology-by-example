---
value: true
status: lean
lean: TopologyByExample.SpikedHurewiczSet.isolated_baire
---
Let $D$ be the set of added points $(d_i,\frac1{n+1})$ with $i\le n$. Such a point has a finite neighbourhood, consisting
of the points of $X$ of height greater than $\frac1{n+2}$, so it is isolated.

The set $D$ is dense. For let $a\in A$, let $V$ be a neighbourhood of $a$ and let $\varepsilon>0$. Choose $i$ with
$d_i\in V$, and then $n\ge i$ with $\frac1{n+1}<\varepsilon$. The point $(d_i,\frac1{n+1})$ of $D$ lies in
$V\times(-\varepsilon,\varepsilon)$.

Every dense open set contains every isolated point. So the intersection of countably many dense open sets contains
$D$ and is dense. $\blacksquare$
