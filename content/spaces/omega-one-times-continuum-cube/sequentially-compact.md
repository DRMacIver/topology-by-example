---
value: false
status: lean
lean: TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod
lean_proof: "TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.OmegaOne"
---
Fix $\alpha \in \omega_1$, and suppose for contradiction that
$\omega_1 \times I^{\mathfrak{c}}$ is sequentially compact. Given any sequence
$(y_n)_{n \in \mathbb{N}}$ in $I^{\mathfrak{c}}$, the lifted sequence
$((\alpha, y_n))_{n \in \mathbb{N}}$ would have a convergent subsequence in
$\omega_1 \times I^{\mathfrak{c}}$, and its image under the continuous
projection onto the second factor would be a convergent subsequence of $(y_n)$
in $I^{\mathfrak{c}}$. This contradicts the fact that the continuum cube is
[not sequentially compact](../continuum-cube/sequentially-compact.md). $\blacksquare$
