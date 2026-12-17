---
property: sigma-compact
value: true
status: lean
when: [cofinite]
lean: TopologyByExample.ExceptionWedge.sigmaCompactSpace
lean_proof: "by subst c; exact TopologyByExample.ExceptionWedge.sigmaCompactSpace"
---
Write the network as a countable union of compact sets $K_n$ containing
its chosen point. For each $n$, the union of the copies of $K_n$ is compact.
An open cover member containing $p$ leaves just finitely many compact
copies to cover. These unions cover the wedge. $\blacksquare$
