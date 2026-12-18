---
property: sigma-compact
value: true
status: lean
when: [sequences, cofinite]
lean: TopologyByExample.ExceptionWedge.sigmaCompactSpace
lean_proof: "by subst b; subst c; exact TopologyByExample.ExceptionWedge.sigmaCompactSpace"
---
Cover the sequence space by compact boxes $[-n,n]^n$ extended by zeros.
For each $n$ take the union of the corresponding boxes over all arms.
An open cover member containing $p$ leaves only finitely many compact
boxes to cover, so this union is compact. $\blacksquare$
