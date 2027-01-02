---
property: separable
value: false
when: [infinite-index]
status: lean
lean: TopologyByExample.SharpGraphs.AdditiveGraph.not_separableSpace
lean_proof: 'TopologyByExample.SharpGraphs.AdditiveGraph.not_separableSpace F D U r'
---
Suppose that $X$ is separable. Mapping $x\in X$ to the component in $G_D$ of the first coordinate $v\in V$ of $x$ is continuous. So its image $A$ is a separable subset of $G_D$.

The set $A$ is dense in $G_D$, and in fact equal to it. For $a\in G_D$ let $e\in E$ be the point $((0,a),0)$ of $V\times U$. By the theorem on
[nearby points](../../../theorems/transversal-graph-nearby-points.md) there is an $x\in X$ with the same component $a$ in $G_D$.

So $G_D$ is separable. But for $I\subseteq D$ let $a_I\in G_D$ be the family with the entry $\chi_1$ at the elements of $I$ and zeros
elsewhere. There are uncountably many sets $I\subseteq D$, and $\|a_I-a_{I'}\|=1$ for $I\ne I'$. The open balls of radius $\frac12$ about the $a_I$ are disjoint, a contradiction. $\blacksquare$
