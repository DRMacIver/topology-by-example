---
name: Completely normal Artinian $T_0$ spaces have finite homeomorphism groups
kind: implication
hypotheses: [artinian, completely-normal, t0]
conclusion: finite-homeomorphism-group
status: lean
lean: TopologyByExample.ArtinianSpace.finite_group
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[Artinian](../properties/artinian.md) [$T_0$ space](../properties/t0.md)
has a [finite homeomorphism group](../properties/finite-homeomorphism-group.md).

## Proof

There are
[only finitely many permutations of indistinguishability classes induced by homeomorphisms](artinian-completely-normal-finite-action.md).
Every class is a singleton by the $T_0$ axiom, so each such permutation
determines its homeomorphism. $\blacksquare$
