/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanAssemblyCounterexample
import TopologyByExample.Operators.Sum

/-!
# Passing absorption along a product decomposition

Suppose adding a summand `D` to `K` preserves the homeomorphism type of `C_p(K)`.
Then adding `D` also works for every `X` whose function space splits off `C_p(K)`
as a factor. For the convergent sequence `K`, this factor is just the space of
null sequences with pointwise convergence.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.FanReal

open TkachukCpVol4 Carry FanAssembly

variable {D K X Z : Type} [TopologicalSpace D] [TopologicalSpace K]
  [TopologicalSpace X] [TopologicalSpace Z]

/-- Regroup the factors so that the given homeomorphism acts on `C_p(D) × C_p(K)`. -/
def absorbFactor (h : CpSpace (D ⊕ K) ≃ₜ CpSpace K) (e : CpSpace X ≃ₜ Z × CpSpace K) :
    CpSpace (D ⊕ X) ≃ₜ CpSpace X := by
  let a := (cpSum D K).symm.trans h
  exact (cpSum D X).trans <| ((Homeomorph.refl (CpSpace D)).prodCongr e).trans <|
    (Homeomorph.prodAssoc (CpSpace D) Z (CpSpace K)).symm.trans <|
    ((Homeomorph.prodComm (CpSpace D) Z).prodCongr (Homeomorph.refl (CpSpace K))).trans <|
    (Homeomorph.prodAssoc Z (CpSpace D) (CpSpace K)).trans <|
    ((Homeomorph.refl Z).prodCongr a).trans e.symm

/-- A factor of pointwise null sequences suffices to absorb the density space. -/
def absorbDensity (c : Codec) (e : CpSpace X ≃ₜ Z × Null) :
    CpSpace (FanDensity.Space ⊕ X) ≃ₜ CpSpace X :=
  absorbFactor (cpHomeo c)
    (e.trans ((Homeomorph.refl Z).prodCongr (FanCompact.cpHomeomorph.trans shift).symm))

/-- Tkachuk 4.2.19. The new summand prevents the sum from being a k-space. -/
theorem not_toRealIsKOmega (c : Codec) (e : CpSpace ℝ ≃ₜ Z × Null) :
    ¬ TEquivToRealIsKOmega := by
  have ht : T35Space (FanDensity.Space ⊕ ℝ) := by
    let _ := FanDensity.t35
    exact ⟨⟩
  exact fun h ↦ not_kSpace ℝ (h _ ht ⟨absorbDensity c e⟩).2

end TopologyByExample.OpenProblems.Solutions.FanReal
