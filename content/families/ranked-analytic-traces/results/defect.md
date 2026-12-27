---
name: 'A missing limit in the code'
order: 18
status: lean
lean: TopologyByExample.RankedTrace.defect
when: [continuous, noncompact]
---
## Statement

For noncompact $X$ some closed $F\subseteq X$ has image
$e[r[F]]$ that omits an ordinary limit point $t$.

## Proof

Otherwise the continuous injection $e\circ r$ into the ordinary line
would also be a closed map and hence an embedding. Its range $K$ is
[compact](nowhere.md), contradicting noncompactness. $\blacksquare$
