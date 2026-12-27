---
property: menger
value: false
status: lean
lean: TopologyByExample.CDHBernstein.Bernstein.not_menger
lean_proof: 'letI : PerfectSpace V := perfectSpace_of_module ℝ V; TopologyByExample.CDHBernstein.Bernstein.not_menger A.property'
---
Both $X$ and its complement are [dense](../results/density.md).
If $X$ were Menger, its complement would
[contain a nonempty perfect set](../../../theorems/menger-perfect-remainder.md).
Such a set is [uncountable](../../../theorems/perfect-complete-metric-cantor-injection.md),
contradicting the Bernstein condition. $\blacksquare$
