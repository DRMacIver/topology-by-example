---
property: cut-point-space
value: false
when: [dense, uncountable, totally-separated]
status: lean
lean: TopologyByExample.PinchedCylinder.not_cutPointSpace
lean_proof: "TopologyByExample.PinchedCylinder.not_cutPointSpace d h_dense"
---
Choose $x$ outside the countable range of $d$. Removing $[x,0]$ leaves the [dense connected union of the marked lines](connected.md) intact. Its closure in the remaining space is therefore connected and equals the whole remaining space. $\blacksquare$
