---
value: true
status: lean
lean: TopologyByExample.CompatibleColours.countablyParacompact
---
Give the members of a countable open cover distinct labels in
$\mathbb N$. For each $i$ choose a member $U_i$ containing $x_i$,
and let $c(i)$ be its label. For each cover member $U$ form
$$
V_U=U\cap\bigcup_{i:U_i=U}N(i,\{c\}).
$$
Only $V_{U_i}$ contains $x_i$. If $d_{M,p}\in V_U$, the label
of $U$ must be $p(c)$. Thus distinct cover members give disjoint
open sets. Add each remaining isolated point to one such set whose
corresponding cover member contains it. We have a disjoint open
refinement, locally finite since each point has a neighbourhood
meeting only one member. $\blacksquare$
