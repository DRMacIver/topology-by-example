---
name: The one-point compactification of a T₁ space is completely regular iff the space is Hausdorff and weakly locally compact
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.t1, ~result.completely-regular, arg1.t2]
  - [~arg1.t1, ~result.completely-regular, arg1.weakly-locally-compact]
  - [~arg1.t2, ~arg1.weakly-locally-compact, result.completely-regular]
status: lean
lean: TopologyByExample.completelyRegularSpace_onePoint_iff
lean_proof: "⟨fun _ h ↦ (TopologyByExample.completelyRegularSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.completelyRegularSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.completelyRegularSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩"
---
## Statement

If $X$ is [T₁](../properties/t1.md), then $X^*$ is [completely regular](../properties/completely-regular.md) if and only if $X$ is Hausdorff and [weakly locally compact](../properties/weakly-locally-compact.md). If $X$ is Hausdorff and weakly locally compact, then $X^*$ is completely regular.

## Proof

*If $X$ is Hausdorff and weakly locally compact.* Then $X^*$ is [Hausdorff](one-point-compactification-t2.md) and [compact](one-point-compactification-compact.md). So it is [normal](compact-t2-implies-normal.md), and it is [T₁](t2-implies-t1.md) and so [R₀](t1-implies-r0.md); hence it is completely regular, by the theorem that [normal R₀ spaces are completely regular](normal-r0-implies-completely-regular.md).

*If $X$ is T₁ and $X^*$ is completely regular.* The space $X^*$ is T₁, by the theorem that [a one-point compactification is T₁ iff the space is](one-point-compactification-t1.md). It is [regular](completely-regular-implies-regular.md) and [T₀](t1-implies-t0.md), so it is [Urysohn](t0-regular-implies-urysohn.md) and hence [Hausdorff](urysohn-implies-t2.md). So $X^*$ is Hausdorff, and $X$ is Hausdorff and weakly locally compact, by the theorem that [a one-point compactification is Hausdorff iff the space is Hausdorff and weakly locally compact](one-point-compactification-t2.md). $\blacksquare$
