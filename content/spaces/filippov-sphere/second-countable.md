---
value: false
status: lean
lean: TopologyByExample.FilippovSphere.not_secondCountableTopology
lean_proof: 'TopologyByExample.FilippovSphere.not_secondCountableTopology required_pos_ch'
---
## Proof

Suppose $X$ were second countable. Consider the map
$$
 x\longmapsto (q(x),\pi(x))
 \quad\text{from }F(L)\text{ to }X\times\overline D.
$$
It is continuous by the [collapse construction](results/collapse.md). The first coordinate separates all pairs except pairs on the boundary. There the second separates points since those fibres of $\pi$ are singletons. Thus the map embeds the [compact disk](../filippov-disk/compact.md) in a Hausdorff second-countable space. This contradicts the [failure of second countability on the disk](../filippov-disk/metrizable.md). $\blacksquare$
