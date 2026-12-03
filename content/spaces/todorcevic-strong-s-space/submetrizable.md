---
value: true
status: lean
lean: TopologyByExample.TodorcevicStrongSSpace.submetrizableSpace
lean_proof: TopologyByExample.TodorcevicStrongSSpace.submetrizableSpace required_pos_bounding_2d_number_2d_aleph_2d_one
---
As shown in the [proof of the compact clopen neighbourhood base](results/compact-clopen-basis.md), the map $f : X \to \mathbb{N}^{\mathbb{N}}$ sending $\alpha$ to $f_\alpha$ is continuous and injective into the Baire space $\mathbb{N}^{\mathbb{N}}$. Because $\mathbb{N}^{\mathbb{N}}$ is metrizable (for instance by the metric $d(g, h) = 2^{-\Delta(g, h)}$ for $g \ne h$ and $d(g, g) = 0$, which satisfies the ultrametric triangle inequality since $\Delta(g, h) \ge \min(\Delta(g, k), \Delta(k, h))$), pulling back this metric along $f$ yields a coarser metrizable topology on $X$. Hence $X$ is submetrizable. $\blacksquare$
