---
name: Semi-Hausdorff spaces of finite cellularity
kind: implication
hypotheses: [countably-many-regular-open-sets, semi-hausdorff]
conclusion: finite
status: lean
lean: TopologyByExample.SemiHausdorffSpace.finite_of_regularOpens
---
## Statement

Every [semi-Hausdorff](../properties/semi-hausdorff.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [finite](../properties/finite.md).

## Proof

The [regular open algebra is finite](finite-regular-open-algebra.md).
Send each point to the family of regular open sets containing it.
Distinct points have distinct families by the semi-Hausdorff axiom.
There are only finitely many such families. $\blacksquare$
