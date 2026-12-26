---
property: path-connected
when: [enumeration]
value: true
status: lean
lean: TopologyByExample.PinchedCylinder.pathPreconnectedSpace
lean_proof: "TopologyByExample.PinchedCylinder.pathPreconnectedSpace d h_enumeration"
---
Every point lies on a marked line. Any two marked lines can be linked by following a finite succession of lines over consecutive terms of the sequence. At each step pass from the line over $d_n$ to the one over $d_{n+1}$ at height $n$. Each part of the path within a line is the image of an interval under the continuous map $t\mapsto[d_n,t]$. $\blacksquare$
