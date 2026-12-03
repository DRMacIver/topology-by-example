---
value: false
status: lean
lean: TopologyByExample.CocountableFibre.not_lindelofSpace
lean_proof: TopologyByExample.CocountableFibre.not_lindelofSpace (ℝ ⊕ ℝ)
---
## Proof

For each $\lambda \in \Lambda$, the set $U_\lambda = B \cup \{p_\lambda\}$ is open (it is the union of the basic neighbourhood $\{p_\lambda\} \cup A_\lambda$ and the isolated singletons of $B$). The sets $U_\lambda$ ($\lambda \in \Lambda$) cover $X$, and each contains only one upper point, so every subcover must include all of them.

The set $\Lambda = \mathbb{N}^B$ is uncountable: sending each $b \in B$ to the indicator function of $\{b\}$ gives an injection from the uncountable set $B$ into $\Lambda$. Hence this open cover has no countable subcover. $\blacksquare$
