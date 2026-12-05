---
value: true
status: lean
lean: TopologyByExample.FilippovDisk.compactSpace
lean_proof: TopologyByExample.FilippovDisk.compactSpace required_pos_ch
---
## Proof

By Tychonoff’s theorem, the product $\overline{D} \times (S^1)^L$ of compact Hausdorff spaces is
compact. For each $p \in L$, the maps $(q, \omega) \mapsto |q - p|\,\omega(p)$ and
$(q, \omega) \mapsto q - p$ from $\overline{D} \times (S^1)^L$ to $\mathbb{C}$ are continuous, so
their equalizer $\{(q, \omega) : |q - p|\,\omega(p) = q - p\}$ is closed in
$\overline{D} \times (S^1)^L$. As the intersection of these closed sets over all $p \in L$, $F(L)$
is a closed subspace of a compact space and is therefore compact. $\blacksquare$
