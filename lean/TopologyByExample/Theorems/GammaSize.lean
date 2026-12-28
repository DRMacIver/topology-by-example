/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectivePseudo
import TopologyByExample.Theorems.OmegaLindelofPowers
import TopologyByExample.Theorems.GammaJordan

/-!
# Cardinal hypotheses giving the γ property on ω-Lindelöf spaces

Use the pseudointersection criterion on a homeomorphic small copy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal TopologicalSpace

namespace TopologyByExample.SelectionPrinciples.OmegaGamma

open CoverGames CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem of_small_lift (h : CountableSubcover .omega X)
    (hs : #X < lift.{u} pseudoIntersectionNumber) : OmegaGamma X := by
  have : Small.{0} X := small_of_lift_mk_le_lift (c := pseudoIntersectionNumber)
    (by simpa only [lift_uzero] using hs.le)
  let e := (equivShrink.{0} X).symm
  let : TopologicalSpace (Shrink.{0} X) := TopologicalSpace.induced e inferInstance
  let f := e.toHomeomorphOfIsInducing ⟨rfl⟩
  refine OmegaGamma.of_surjective (of_small ?_ ?_) f.continuous f.surjective
  · apply countableSubcover_omega_iff_lindelof_fin.mpr
    intro n
    have := countableSubcover_omega_iff_lindelof_fin.mp h n
    exact LindelofSpace.of_continuous_surjective
      (f := fun z : Fin n → X ↦ fun i ↦ f.symm (z i))
      (continuous_pi fun i ↦ f.symm.continuous.comp (continuous_apply i))
      (fun z ↦ ⟨f ∘ z, funext fun i ↦ f.symm_apply_apply _⟩)
  apply lift_lt.{0, u}.mp
  rw [lift_mk_eq'.mpr ⟨e⟩, lift_uzero]
  exact hs

/-- If 𝔭 = 𝔠, a smaller ω-Lindelöf space has the γ property. -/
theorem of_small_of_p_eq_c (hp : pseudoIntersectionNumber = 𝔠)
    (hs : #X < 𝔠) (h : CountableSubcover .omega X) : OmegaGamma X := by
  apply of_small_lift h
  rwa [hp, lift_continuum]

/-- If 𝔱 > ℵ₁, an ω-Lindelöf space of size ℵ₁ has the γ property. -/
theorem of_aleph_one (ht : ¬ towerNumber = aleph 1)
    (hs : #X = aleph 1) (h : CountableSubcover .omega X) : OmegaGamma X := by
  apply of_small_lift h
  have hp := aleph_one_le_pseudoIntersectionNumber.lt_of_ne fun he ↦
    ht (pseudoIntersectionNumber_eq_aleph_one_iff_towerNumber_eq.mp he.symm)
  rw [hs]
  simpa using lift_lt.{0, u}.mpr hp

end TopologyByExample.SelectionPrinciples.OmegaGamma
