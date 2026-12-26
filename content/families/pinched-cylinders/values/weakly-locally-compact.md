---
property: weakly-locally-compact
when: [weakly-locally-compact]
value: true
status: lean
lean: TopologyByExample.PinchedCylinder.weaklyLocallyCompactSpace
lean_proof: "TopologyByExample.PinchedCylinder.weaklyLocallyCompactSpace d"
---
In $X\times\mathbb R$ choose a compact neighbourhood of each point of the [finite fibre](../results/finite-fibres.md) over $y$. Their union $K$ is compact and its interior contains the fibre. Then $q(K)$ is compact and contains the open neighbourhood $P(d)\setminus q((X\times\mathbb R)\setminus\operatorname{int}K)$ of $y$, since [the projection is closed](../results/closed-projection.md). $\blacksquare$
