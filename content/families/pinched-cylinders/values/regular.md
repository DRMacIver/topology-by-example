---
property: regular
when: [regular]
value: true
status: lean
lean: TopologyByExample.PinchedCylinder.regularSpace
lean_proof: "TopologyByExample.PinchedCylinder.regularSpace d"
---
Let $U$ be a neighbourhood of $y$ in $P(d)$. Its preimage is a neighbourhood of the [finite fibre](../results/finite-fibres.md) over $y$ in the regular product $X\times\mathbb R$. Choose an open set $V$ containing the fibre with $\overline V\subseteq q^{-1}(U)$, by shrinking at each point of the fibre and taking a finite union. Then $q(\overline V)$ is [closed](../results/closed-projection.md) and lies in $U$. It contains the open neighbourhood $P(d)\setminus q((X\times\mathbb R)\setminus V)$ of $y$. $\blacksquare$
