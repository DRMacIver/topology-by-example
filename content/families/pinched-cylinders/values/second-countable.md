---
property: second-countable
when: [second-countable]
value: true
status: lean
lean: TopologyByExample.PinchedCylinder.secondCountableTopology
lean_proof: "TopologyByExample.PinchedCylinder.secondCountableTopology d"
---
Take all finite unions $U$ of members of a countable base of $X\times\mathbb R$. For each $U$ the set $P(d)\setminus q((X\times\mathbb R)\setminus U)$ is open by [closedness of the projection](../results/closed-projection.md). It consists of the points whose entire fibres lie in $U$. Given $y$ and an open neighbourhood $V$ of $y$, cover its [finite fibre](../results/finite-fibres.md) by finitely many basic sets inside $q^{-1}(V)$. The open set corresponding to their union contains $y$ and lies in $V$. This gives a countable base. $\blacksquare$
