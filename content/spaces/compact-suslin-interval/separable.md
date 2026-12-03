---
value: false
status: lean
lean: TopologyByExample.SuslinProductCone.interval_not_separable
lean_proof: by exact TopologyByExample.SuslinProductCone.interval_not_separable required_pos_binary_2d_souslin_2d_tree
---
Suppose $S = [a, b]$ were separable, with a countable dense subset $D$. Because $(a, b)$ is open in $S$, every nonempty open subset of $(a, b)$ is open in $S$ and therefore meets $D$, making $D \cap (a, b)$ a countable dense subset of $(a, b)$. Since $a < b$ and the order on $L$ is dense, $(a, b)$ is a nonempty open interval of the [nowhere-separable Suslin line](../suslin-line/index.md), contradicting that no nonempty open interval of $L$ is separable. $\blacksquare$
