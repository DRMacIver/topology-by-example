---
property: has-countable-dispersion-set
value: false
status: lean
lean: TopologyByExample.LayeredPairing.not_hasCountableDispersionSet
lean_proof: "TopologyByExample.LayeredPairing.not_hasCountableDispersionSet R"
---
Let $D$ be a countable set of orbits, and let $S$ be the set of all other orbits. We show that $S$ is connected. Since [nonempty open subsets of $X$ are uncountable](../../../glossary/layered-pairing.md), the set $S$ has more than one point. So the complement of $D$ is not totally disconnected.

Suppose that $S$ is covered by two open sets $O_1$ and $O_2$ that both meet $S$, and that $O_1\cap O_2\cap S=\varnothing$. There are sets $G_1$ and $G_2$, open in the layered topology, that contain orbits belonging to $S$ and satisfy $G_1^*\subseteq O_1$ and $G_2^*\subseteq O_2$. By the second property of a layered pairing there is a point $z\in G_1$ with $\sigma(z)\in G_2$ whose orbit is not in $D$. We may assume that its orbit belongs to $O_1$. Then $O_1$ contains $H^*$ for a set $H\ni\sigma(z)$ that is open in the layered topology. The set $H\cap G_2$ contains an orbit that is not in $D$. This orbit belongs to $O_1\cap O_2\cap S$, a contradiction. $\blacksquare$
