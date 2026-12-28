---
name: 'No $G_\delta$ points for uncountable domains'
order: 8
status: lean
lean: TopologyByExample.OrdinalFunction.not_gdelta
when: [uncountable-domain]
---
## Statement

If $\alpha>0$, no point of $H_\alpha(G)$ is a
[$G_\delta$ point](../../../properties/gdelta-points.md).

## Proof

Suppose $\{f\}=\bigcap_n U_n$ with each $U_n$ open. For each $n$
choose a finite set of coordinates on which agreement with $f$
forces membership in $U_n$. Their union misses some successor
ordinal $i+1<\kappa$, since $\kappa$ is uncountable. The singleton
$\{i+1\}$ is clopen, so changing $f$ at just this point gives a
different continuous function in every $U_n$. $\blacksquare$
