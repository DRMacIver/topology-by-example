---
name: Diamond implies a normal binary Souslin tree exists
kind: general
status: lean
lean: TopologyByExample.SetTheory.existsBinarySouslinTree_of_diamond
axiom_implication:
  hypothesis: diamond
  conclusion: binary-souslin-tree
references:
  - source: jensen-1972-fine-structure
    locator: §6
  - source: kunen-1980-independence-proofs
    locator: Chapter II, Theorem 7.8
---
## Statement

[Diamond](../axioms/diamond.md) implies the [existence of a normal binary Souslin tree](../axioms/binary-souslin-tree.md).

## Proof

Construct a binary tree $T \subseteq 2^{<\omega_1}$ by transfinite recursion on countable ordinals $\alpha < \omega_1$, maintaining at every countable stage that each node extends to every higher level and splits at every successor level. At a limit ordinal $\lambda < \omega_1$, check whether the diamond guess $D_\lambda$ encodes a maximal antichain of the tree constructed below level $\lambda$; if so, include in level $\lambda$ only branches passing through nodes above $D_\lambda$, sealing that maximal antichain at level $\lambda$. Because any maximal antichain $A \subseteq T$ is guessed on a stationary set of stages where $A \cap T_{<\lambda}$ is already maximal in $T_{<\lambda}$, $A$ is sealed at some countable level and is therefore countable. $\blacksquare$
