/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleFactors

/-!
# Projections to subproducts and to mixed pairs

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics MichaelModification ScaleSets SelectionPrinciples CoverGames

namespace Pair

variable (p : Pair)

variable {I : Type} (c : I → Bool)

theorem onto (i : I) : Function.Surjective (fun z : p.Product c ↦ z i) := by
  have (j : I) := (p.side (c j)).nontrivial
  exact Function.surjective_eval i

theorem two {i j : I} (h : i ≠ j) :
    Function.Surjective (fun z : p.Product c ↦ (z i, z j)) := by
  classical
  rintro ⟨x, y⟩
  obtain ⟨z⟩ := p.nonempty c
  refine ⟨Function.update (Function.update z i x) j y, ?_⟩
  simp [Function.update_of_ne h]

/-- With both colours present there is a non-Lindelöf continuous image. -/
theorem mixed_product (h : ∃ i j, c i = false ∧ c j = true) :
    ¬LindelofSpace (p.Product c) := by
  obtain ⟨i, j, hi, hj⟩ := h
  have hn : i ≠ j := fun he ↦ Bool.false_ne_true (hi.symm.trans (he ▸ hj))
  intro hl
  have he : LindelofSpace ((p.side (c i)).Space × (p.side (c j)).Space) :=
    LindelofSpace.of_continuous_surjective
      ((continuous_apply i).prodMk (continuous_apply j)) (p.two c hn)
  rw [hi, hj] at he
  exact p.mixed he

/-- In the single-colour case the finite product has the same selection
property as its factor. -/
theorem pure [Finite I] (h : ∃ b, c = fun _ ↦ b) :
    ∃ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ atTop ∧ Chooses U (p.Product c) := by
  obtain ⟨b, rfl⟩ := h
  let t := (p.side b).fst
  exact ⟨t.U, t.free, t.fast.power t.free I⟩

theorem omega [Finite I] (h : ∃ b, c = fun _ ↦ b) :
    Wins .omega .fin .sequence (p.Product c) := by
  obtain ⟨b, rfl⟩ := h
  exact (p.side b).fst.fast.omega (p.side b).fst.free I

end Pair

end TopologyByExample.MichaelScale
