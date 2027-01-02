---
property: compact
value: false
status: lean
lean: TopologyByExample.SharpGraphs.AdditiveGraph.not_compactSpace
lean_proof: 'TopologyByExample.SharpGraphs.AdditiveGraph.not_compactSpace F D U r'
---
Suppose that $X$ is compact. Then its image $S$ under the projection to $V$ is compact, and so closed in $V$. By the theorem on
[nearby points](../../../theorems/transversal-graph-nearby-points.md) every point of $V$ is a limit of points of $S$. So $S=V$.

But $S$ is a proper subset of $V$. To see this, choose a continuous injection $j\colon\{0,1\}^{\mathbb N}\to[0,1]$ and apply the last property in the
[construction](../../../theorems/transversal-graph-construction.md) to the maps
$$
\varphi(z)=\big(((\chi_{j(z)},0,0,0,0),0),0\big)\in V\times U,\qquad y(z)=\big((0,\chi_{j(z)},0,0,0),0\big)\in V .
$$
They are continuous because $\|\chi_s-\chi_t\|=|s-t|$. The projection of $\varphi(z)$ to $V$ is an injective function of $z$, and so is $y(z)$ minus any scalar multiple of it, as the second entry shows. So some $y(z)$ is not in the span of $B\cup\{\theta\}$, which contains $S$.
$\blacksquare$
