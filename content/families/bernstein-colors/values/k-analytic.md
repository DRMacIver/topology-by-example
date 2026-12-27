---
property: k-analytic
value: false
status: lean
lean: TopologyByExample.CDHBernstein.Bernstein.not_kanalytic
lean_proof: 'letI : PerfectSpace V := perfectSpace_of_module ℝ V; TopologyByExample.CDHBernstein.Bernstein.not_kanalytic A.property'
---
There is a [continuous real image](../results/interval.md) of $X$
containing $[0,1]$. If $X$ were K-analytic, some
[compact subset would have an image of positive measure](../../../theorems/k-analytic-compact-positive-image.md).
But every [compact subset](../results/compact.md) is countable. $\blacksquare$
