---
property: countable-chain-condition
when: [ccc]
value: true
status: lean
lean: TopologyByExample.LayeredPairing.ccc
lean_proof: "fun S hS hd ↦ TopologyByExample.LayeredPairing.ccc R h_ccc S hS hd"
---
Let $\mathcal S$ be a family of disjoint nonempty open sets of orbits. For every $S\in\mathcal S$ there are a nonempty open set $U_S\subseteq X$ and a label $p_S$ such that $S$ contains every orbit that is contained in $\{y\in U_S:\ell(y)\ge p_S\}$. Let $S,T\in\mathcal S$ be different with $p_S=p_T$. If $U_S\cap U_T$ were nonempty, then by the second property of a layered pairing it would contain an orbit whose points have the label $p_S$, and this orbit would belong to $S\cap T$. So $U_S\cap U_T=\varnothing$. Since $X$ satisfies the countable chain condition, there are only countably many $S\in\mathcal S$ with a given label $p_S$. As $P$ is countable, $\mathcal S$ is countable. $\blacksquare$
