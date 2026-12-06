---
name: 'Martin’s axiom at $\aleph_1$ excludes normal binary Souslin trees'
kind: general
status: lean
lean: TopologyByExample.SetTheory.not_existsBinarySouslinTree_of_maAlephOne
axiom_implication:
  hypothesis: martins-axiom-aleph-one
  conclusion: ~binary-souslin-tree
references:
  - source: kunen-1980-independence-proofs
    locator: Chapter II, Theorem 2.13
  - source: halbeisen-2025-combinatorial-set-theory
    locator: Chapter 20
---
## Statement

[Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md) implies that [no normal binary Souslin tree exists](../axioms/binary-souslin-tree.md).

## Proof

Suppose $T$ is a normal binary Souslin tree. Equipped with its tree order, $T$ is a nonempty ccc partial order (an antichain in the forcing order is an antichain in the tree, hence countable). For each countable ordinal $\alpha < \omega_1$, the set $D_\alpha$ of nodes of height at least $\alpha$ is open dense because every node of a normal tree extends to every higher countable level. Applying $\mathsf{MA}(\aleph_1)$ to $\{D_\alpha : \alpha < \omega_1\}$ produces a filter $G \subseteq T$ meeting every level, which is an uncountable chain in $T$, contradicting that $T$ is a Souslin tree. $\blacksquare$
