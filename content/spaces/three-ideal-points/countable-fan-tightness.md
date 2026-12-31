---
value: true
status: lean
lean: TopologyByExample.FiniteEnds.Three.fan
lean_proof: >-
  TopologyByExample.FiniteEnds.Three.fan TopologyByExample.MADSlicing.labelledFamily
  (TopologyByExample.FiniteEnds.Blocks.linear TopologyByExample.FiniteEnds.Three.chosen)
  (TopologyByExample.FiniteEnds.Blocks.diagonal TopologyByExample.FiniteEnds.Three.chosen)
---
For the ideal of finite sets and a decreasing sequence of infinite
sets $Q_n$, choose a point above $n$ in $Q_n$. The union of the
singleton choices is infinite.

For $\mathcal R$ and a decreasing sequence of sets $Q_n$ outside
$\mathcal R$, choose $i=i(n)$ with
$|Q_n\cap D_i|>n(i+1)$. Take the finite set $Q_n\cap D_i$.
Their union lies outside $\mathcal R$.

[Adjoining the indicated almost disjoint families](../../theorems/fan-tightness-almost-disjoint-extension.md)
preserves these finite selections. Apply the
[ideal point test](../../theorems/fan-tightness-at-ideal-points.md).
$\blacksquare$
