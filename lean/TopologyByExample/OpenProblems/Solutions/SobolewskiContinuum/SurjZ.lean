/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.SurjPhi
public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.ZDefs

/-!
# A weakly chainable uniquely arcwise connected continuum: the booklet maps onto `X`

Sobolewski's chainable booklet `Z` (M. Sobolewski, *A weakly chainable uniquely arcwise
connected continuum without the fixed point property*, Fund. Math. 228 (2015), 81–86, read in
full) maps continuously onto the agents' model `X` of his continuum. The map `Phi` of the
parameter space onto `X` is `Fmap` on the limit segments, where `Fmap` does not depend on the
page; the fibres of the booklet map `Gz` live on the limit segments, so `Phi` descends through
the quotient map `Kset → Z`. Following the paper, which maps its booklet onto its continuum;
the concrete map is the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

namespace Surj

/-- `Phi` as a map from the parameter space to `X`. -/
noncomputable def PhiK (x : Kset) : SobX := ⟨Phi x, Phi_mem x.property⟩

/-- `PhiK` is continuous. -/
theorem continuous_PhiK : Continuous PhiK :=
  (continuousOn_iff_continuous_domRestrict.1 continuousOn_Phi).subtype_mk _

/-- `Phi` is constant on the fibres of the booklet map. -/
theorem PhiK_eq_of_GzK_eq {x y : Kset} (h : GzK x = GzK y) : PhiK x = PhiK y := by
  have h' : Gz x = Gz y := congrArg Subtype.val h
  rw [Gz_eq_iff x.property y.property] at h'
  apply Subtype.ext
  change Phi x = Phi y
  rcases h' with h' | ⟨h1, h0, -⟩ | ⟨h1, h0, -⟩
  · rw [Subtype.ext h']
  · rw [Phi_of_boundary (Or.inl h0), Phi_of_boundary (Or.inl (by rw [← h1, h0]))]
    simp [Fmap, ← h1, h0, psi]
  · rw [Phi_of_boundary (Or.inr h0), Phi_of_boundary (Or.inr (by rw [← h1, h0]))]
    simp [Fmap, ← h1, h0, psi]

/-- The map from the booklet onto `X`. -/
noncomputable def zToX (z : ZSpace) : SobX := PhiK (Function.surjInv surjective_GzK z)

/-- The map from the booklet lifts `PhiK`. -/
theorem zToX_GzK (x : Kset) : zToX (GzK x) = PhiK x :=
  PhiK_eq_of_GzK_eq (Function.surjInv_eq surjective_GzK (GzK x))

end Surj

open Surj in
/-- **Sobolewski's booklet maps continuously onto `X`.** -/
theorem exists_continuous_surjective_ZSpace_SobX :
    ∃ f : ZSpace → SobX, Continuous f ∧ Function.Surjective f := by
  refine ⟨zToX, ?_, ?_⟩
  · rw [isQuotientMap_GzK.continuous_iff]
    have : zToX ∘ GzK = PhiK := funext zToX_GzK
    rw [this]
    exact continuous_PhiK
  · rintro ⟨y, hy⟩
    rw [← Phi_image] at hy
    obtain ⟨x, hx, rfl⟩ := hy
    exact ⟨GzK ⟨x, hx⟩, by rw [zToX_GzK]; rfl⟩

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum
