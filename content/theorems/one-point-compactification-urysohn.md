---
name: A one-point compactification is Urysohn iff the space is Hausdorff and weakly locally compact
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.urysohn, arg1.t2]
  - [~result.urysohn, arg1.weakly-locally-compact]
  - [~arg1.t2, ~arg1.weakly-locally-compact, result.urysohn]
status: lean
lean: TopologyByExample.t25Space_onePoint_iff
lean_proof: "⟨fun h ↦ (TopologyByExample.t25Space_onePoint_iff.1 h).1, fun h ↦ (TopologyByExample.t25Space_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.t25Space_onePoint_iff.2 ⟨h₁, h₂⟩⟩"
---
## Statement

$X^*$ is [Urysohn](../properties/urysohn.md) if and only if $X$ is Hausdorff and
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

*If $X$ is Hausdorff and weakly locally compact.* Then $X^*$ is
[Hausdorff](one-point-compactification-t2.md) and
[compact](one-point-compactification-compact.md). So it is
[weakly locally compact](compact-implies-weakly-locally-compact.md) and therefore
[regular](t2-weakly-locally-compact-implies-regular.md), and it is
[T₁](t2-implies-t1.md) and so [T₀](t1-implies-t0.md). Hence it is Urysohn, by the
theorem that [regular T₀ spaces are Urysohn](t0-regular-implies-urysohn.md).

*If $X^*$ is Urysohn.* Then it is [Hausdorff](urysohn-implies-t2.md), so $X$ is
Hausdorff and weakly locally compact, by the theorem that
[a one-point compactification is Hausdorff iff the space is Hausdorff and weakly locally compact](one-point-compactification-t2.md).
$\blacksquare$
