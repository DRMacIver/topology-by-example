---
name: The one-point compactification of a T₁ space is normal iff the space is Hausdorff and weakly locally compact
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.t1, ~result.normal, arg1.t2]
  - [~arg1.t1, ~result.normal, arg1.weakly-locally-compact]
  - [~arg1.t2, ~arg1.weakly-locally-compact, result.normal]
status: lean
lean: TopologyByExample.normalSpace_onePoint_iff
lean_proof: "⟨fun _ h ↦ (TopologyByExample.normalSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.normalSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.normalSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩"
---
## Statement

If $X$ is [T₁](../properties/t1.md), then $X^*$ is [normal](../properties/normal.md) if and only if $X$ is Hausdorff and [weakly locally compact](../properties/weakly-locally-compact.md). If $X$ is Hausdorff and weakly locally compact, then $X^*$ is normal.

## Proof

*If $X$ is Hausdorff and weakly locally compact.* Then $X^*$ is [Hausdorff](one-point-compactification-t2.md) and [compact](one-point-compactification-compact.md). So it is normal, by the theorem that [compact Hausdorff spaces are normal](compact-t2-implies-normal.md).

*If $X$ is T₁ and $X^*$ is normal.* The space $X^*$ is T₁, by the theorem that [a one-point compactification is T₁ iff the space is](one-point-compactification-t1.md). It is [R₀](t1-implies-r0.md), so it is [completely regular](normal-r0-implies-completely-regular.md), hence [regular](completely-regular-implies-regular.md); it is [T₀](t1-implies-t0.md), so it is [Urysohn](t0-regular-implies-urysohn.md) and hence [Hausdorff](urysohn-implies-t2.md). So $X^*$ is Hausdorff, and $X$ is Hausdorff and weakly locally compact, by the theorem that [a one-point compactification is Hausdorff iff the space is Hausdorff and weakly locally compact](one-point-compactification-t2.md). $\blacksquare$
