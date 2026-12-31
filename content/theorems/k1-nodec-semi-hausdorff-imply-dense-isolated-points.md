---
name: 'Semi-Hausdorff nodec $k_1$-spaces have dense isolated points'
kind: implication
hypotheses: [k1-space, semi-hausdorff, nodec]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.NodecSpace.denseIsolated_of_semiHausdorff
---
## Statement

Every [semi-Hausdorff](../properties/semi-hausdorff.md)
[nodec](../properties/nodec.md) [$k_1$-space](../properties/k1-space.md)
has [dense isolated points](../properties/dense-isolated-points.md).

## Proof

In a nodec $k_1$-space the
[hyperconnected open sets have dense union](nodec-k1-hyperconnected-open-family.md).
Let $H$ be one of these open sets and $x\in H$. If $U$ is a regular
open neighbourhood of $x$, then $H\cap U$ is nonempty and open in
$H$, hence [dense there](../properties/hyperconnected.md). This gives $H\subseteq\overline U$ and
therefore $H\subseteq\operatorname{int}\overline U=U$.

Semi-Hausdorffness lets $U$ omit any prescribed point other than $x$,
so $H=\{x\}$. $\blacksquare$
