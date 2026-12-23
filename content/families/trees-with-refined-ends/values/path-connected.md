---
property: path-connected
when: [ends]
value: true
status: lean
lean: TopologyByExample.EndTree.Space.pathConnectedSpace
lean_proof: "letI := TopologyByExample.EndTree.Space.pathConnectedSpace h_ends; inferInstance"
---
All points $[x,0]$ with $x\in C$ are equal, since no $t_n$ is negative. By [the description of the space](../index.md) the map $s\mapsto[x,s]$ is continuous. So its restriction to $[0,t]$ is a path from this point to $[x,t]$. $\blacksquare$
