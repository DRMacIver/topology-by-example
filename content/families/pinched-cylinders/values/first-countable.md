---
property: first-countable
when: [first-countable]
value: true
status: lean
lean: TopologyByExample.PinchedCylinder.firstCountableTopology
lean_proof: "TopologyByExample.PinchedCylinder.firstCountableTopology d"
---
Fix $y$ and choose a countable base of open neighbourhoods at each point of its [finite fibre](../results/finite-fibres.md) in the first countable space $X\times\mathbb R$. There are only countably many unions $U$ formed by taking one neighbourhood from each base. For each such union, take the set of points whose fibres lie in $U$. This is an open neighbourhood of $y$ because [the quotient map is closed](../results/closed-projection.md). For a prescribed open neighbourhood of $y$ we may choose every member of the union inside its preimage, so these neighbourhoods form a base. $\blacksquare$
