---
property: second-category
when: [ends]
value: true
status: lean
lean: TopologyByExample.EndTree.Space.not_isMeagre_univ
lean_proof: "TopologyByExample.EndTree.Space.not_isMeagre_univ h_ends"
---
The set $K\setminus E$ is open in the refined topology and not empty, and it has the same subspace topology as in $K$. So it is a locally compact Hausdorff space. By the Baire category theorem it is not a union of countably many nowhere dense subsets. If the whole space were such a union, then the intersections of these sets with the open set $K\setminus E$ would be nowhere dense in $K\setminus E$, a contradiction. $\blacksquare$
