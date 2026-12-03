---
value: false
status: lean
lean: TopologyByExample.SuslinLine.not_compactSpace
lean_proof: by exact TopologyByExample.SuslinLine.not_compactSpace required_pos_binary_2d_souslin_2d_tree
---
## Proof

Because $S$ has no greatest element, the open rays $\{x \in S : x < b\}$ for $b \in S$ cover $S$. Any finite subfamily $\{x \in S : x < b_1\}, \dots, \{x \in S : x < b_n\}$ omits $\max(b_1, \dots, b_n)$ (and the empty subfamily omits every point of the nonempty space $S$). Thus $S$ is not compact. $\blacksquare$
