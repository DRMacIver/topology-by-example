---
property: metrizable
value: false
when: [nonmetrizable-target]
status: lean
lean: TopologyByExample.SharpGraphs.AdditiveGraph.not_metrizableSpace
lean_proof: 'TopologyByExample.SharpGraphs.AdditiveGraph.not_metrizableSpace F D U r h_nonmetrizable_target'
---
Let $\upsilon\colon X\to U$ be the projection. We show that *the sets $\upsilon(N)$ for the neighbourhoods $N$ of $0$ in $X$ form a neighbourhood base of $0$ in $U$*. By
continuity every neighbourhood of $0$ in $U$ contains such a set. Conversely let $N$ be given. It contains all $(v,u)\in X$ with $\|v\|<\delta$ and $u\in O$, for some
$\delta\in(0,1]$ and some open neighbourhood $O$ of $0$ in $U$. Let $u\in O$. By the theorem on [nearby points](../../../theorems/transversal-graph-nearby-points.md), applied to $(0,u)$ and
$\delta/2$, there is a point $(v,u)\in X$ with $\|v\|\le\delta/2$. So $u\in\upsilon(N)$, and $\upsilon(N)\supseteq O$ is a neighbourhood of $0$.

Suppose that $X$ is metrizable. Then $0$ has a countable neighbourhood base in $X$, and hence also in $U$. By translation the topological group $U$ is first countable. So it is
[pseudometrizable](../../../theorems/first-countable-admits-group-structure-implies-pseudometrizable.md), and as a Hausdorff space it is metrizable. This contradicts the assumption. $\blacksquare$
