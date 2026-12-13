---
value: false
status: lean
lean: TopologyByExample.CHBouquet.Ordinal.not_firstCountableTopology
lean_proof: TopologyByExample.CHBouquet.Ordinal.not_firstCountableTopology required_pos_ch
---
## Proof

Fix a shared port $q$ distinct from the replaced port $p_0$, and suppose $(V_n)_{n \in \mathbb{N}}$ is a countable neighbourhood base at $q$. Choose distinct indices $\alpha_n \in \omega_1$; since $q$ is non-isolated in the connected metric model copy and the ports are closed discrete, each $V_n$ meets the bulk of copy $\alpha_n$ in a point $x_n$. The set $\{x_n : n \in \mathbb{N}\}$ meets the spine emptily and meets each copy in at most one point, so it is closed and misses $q$, yet its open complement contains no $V_n$. $\blacksquare$
