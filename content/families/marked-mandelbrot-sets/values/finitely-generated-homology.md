---
property: finitely-generated-homology
value: false
status: lean
lean: TopologyByExample.fgHomology_markedMandelbrotSet_iff
when: [noncritical]
lean_proof: 'fun h => h_noncritical (TopologyByExample.fgHomology_markedMandelbrotSet_iff.mp h)'
---
By the [degree-zero calculation](../results/rank.md), already the
integral homology in degree zero has rank continuum. $\blacksquare$
