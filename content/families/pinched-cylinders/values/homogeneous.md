---
property: homogeneous
value: false
when: [dense, uncountable, totally-separated]
status: lean
lean: TopologyByExample.PinchedCylinder.not_homogeneous
lean_proof: "TopologyByExample.PinchedCylinder.not_homogeneous d h_dense"
---
The marked lines form one [path component](../results/path-components.md) with [dense union](connected.md). Choose $x$ outside the countable range of $d$. Its line is a different path component, closed because it is the [image of a closed set](../results/closed-projection.md). A homeomorphism preserves both path components and density, so none can carry $[d_0,0]$ to $[x,0]$. $\blacksquare$
