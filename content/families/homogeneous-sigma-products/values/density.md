---
property: density-at-most-c
value: false
when: [power-size]
status: lean
lean: TopologyByExample.HomogeneousSigma.large_density
lean_proof: 'TopologyByExample.HomogeneousSigma.large_density ((Cardinal.cantor _).trans_eq h_power_size.symm)'
---
A dense set must include, for each $j\in A$, a tuple differing from
$b$ at $j$. Indeed, the inequality defines a nonempty open set.
But the supports of at most $\mathfrak c$ tuples cover at most
$\mathfrak c$ coordinates, while $|A|=2^{\mathfrak c}$. $\blacksquare$
