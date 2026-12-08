---
name: Separable T₁ countable dense homogeneous rigid spaces have at most one point
kind: implication
hypotheses:
- countable-dense-homogeneous
- rigid
- t1
- separable
conclusion: subsingleton
status: lean
lean: TopologyByExample.PolishSpaces.countableDenseHomogeneous_rigid_t1_separable_subsingleton
---
## Statement

Every [separable](../properties/separable.md) [$T_1$](../properties/t1.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) [rigid](../properties/rigid.md) space [has at most one point](../properties/subsingleton.md).

## Proof

Suppose $x \ne y$. Rigidity precludes two distinct isolated points (which could be transposed), so there is a non-isolated point $p$. Given a countable dense subset $D$, both $D \cup \{p\}$ and $D \setminus \{p\}$ are countable and dense, yet distinct, contradicting that the identity is the only autohomeomorphism. $\blacksquare$
