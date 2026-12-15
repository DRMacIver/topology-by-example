---
value: false
status: lean
lean: TopologyByExample.BabelCube.not_preconnectedSpace
---
Let $D = \{0, 1\}$ carry the discrete topology; it is T₀. By
[the retract result](results/finite-retracts.md) there are continuous maps $s : D \to \mathcal{B}$
and $r : \mathcal{B} \to D$ with $r \circ s = \mathrm{id}_D$, so $r$ is surjective. Then
$r^{-1}(0)$ and $r^{-1}(1)$ are disjoint nonempty open sets covering $\mathcal{B}$. $\blacksquare$
