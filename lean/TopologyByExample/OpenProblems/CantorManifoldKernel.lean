/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# Coanalyticity of Cantor-manifold kernels in three-space

S. Jackson and R. D. Mauldin, *Some complexity results in topology and
analysis*, Fund. Math. 141 (1992), Question 1, p. 81, ask whether the kernel
of a compact subset of three-space is always coanalytic. TBE-OP-3665 asks
instead whether it is always analytic, following a later survey.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.CantorManifoldKernel

/-- For every `n`-dimensional compact subset `X` of `ℝ³` with `n ≥ 1`, is the union of all
`n`-dimensional Cantor manifolds contained in `X` a coanalytic (`Π¹₁`) subset of `X`? -/
def compactInR3KernelCoanalytic : Prop :=
  ∀ (X : Set (Fin 3 → ℝ)) (n : ℕ),
    1 ≤ n → IsCompact X → CoveringDimLe n X → ¬ CoveringDimLe (n - 1) X →
    let kernel : Set X :=
      {x : X | ∃ C : Set X, IsCompact C ∧ CoveringDimLe n C ∧ ¬ CoveringDimLe (n - 1) C ∧
        (∀ S : Set X, IsClosed S → S ⊆ C → (n ≤ 1 ∨ CoveringDimLe (n - 2) S) →
          (n = 1 → S = ∅) → IsConnected ((C \ S : Set X))) ∧ x ∈ C}
    RecentProgress2.IsAnalyticSet kernelᶜ

end TopologyByExample.OpenProblems.CantorManifoldKernel
