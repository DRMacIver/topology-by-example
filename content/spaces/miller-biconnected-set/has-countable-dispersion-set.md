---
value: true
status: lean
lean: TopologyByExample.MillerBiconnectedSet.hasCountableDispersionSet
lean_proof: TopologyByExample.MillerBiconnectedSet.hasCountableDispersionSet required_pos_ch
---
## Proof

Let $D \subseteq M$ be the fixed countable dense seed of the transfinite construction. We claim that $M \setminus D$ is totally disconnected. Suppose for contradiction that $C \subseteq M \setminus D$ is a connected subset containing at least two points. Since $M$ is widely connected, $C$ is dense in $M$. Taking any stage $\alpha < \omega_1$ of the recursion, the trace $S_\alpha$ of the $\alpha$-th local separating curve in $M$ separates $M$, so the dense connected set $C$ must meet $S_\alpha$. By construction, every point of $M$ lying on the $\alpha$-th separating curve belongs to the $\alpha$-th trace subset of $D$, hence to $D$. Thus $C \cap D \neq \emptyset$, contradicting $C \subseteq M \setminus D$. Therefore $D$ is a countable dispersion set of $M$. $\blacksquare$
