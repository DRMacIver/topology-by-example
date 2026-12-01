/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletedDieudonnePlank
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Theorems.ClosedDiscreteContinuum

/-!
# Closed discrete edges of deleted products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology OnePoint Cardinal

namespace TopologyByExample

/-- In a product with one corner removed, the edge at a closed second coordinate is closed
and discrete if the first coordinates left on it are isolated. -/
theorem isClosed_isDiscrete_deletedProduct_edge {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (a : X) (b : Y) (hb : IsClosed ({b} : Set Y))
    (hiso : ∀ x ≠ a, IsOpen ({x} : Set X)) :
    let D := ↥({(a, b)}ᶜ : Set (X × Y))
    let E := {z : D | z.val.2 = b}
    IsClosed E ∧ IsDiscrete E := by
  dsimp only
  refine ⟨hb.preimage (continuous_snd.comp continuous_subtypeVal),
    isDiscrete_iff_forall_mem_exists_isOpen.2 ?_⟩
  intro z hz
  have hne : z.val.1 ≠ a := fun h ↦ z.property (Prod.ext h hz)
  refine ⟨{w | w.val.1 = z.val.1},
    (hiso z.val.1 hne).preimage (continuous_fst.comp continuous_subtypeVal), ?_⟩
  ext w
  change (w.val.1 = z.val.1 ∧ w.val.2 = b) ↔ w = z
  exact ⟨fun h ↦ Subtype.ext (Prod.ext h.1 (h.2.trans hz.symm)), by rintro rfl; exact ⟨rfl, hz⟩⟩

/-- The top edge of the deleted Dieudonné plank is an uncountable closed discrete set. -/
theorem DeletedDieudonnePlank.not_countableExtent :
    ¬∀ s : Set DeletedDieudonnePlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro h
  let E := {z : DeletedDieudonnePlank | z.val.2 = ∞}
  have hE := isClosed_isDiscrete_deletedProduct_edge (Fortissimo.point : Fortissimo OmegaOne)
    (∞ : OnePoint ℕ) isClosed_singleton (by
      intro z hz
      cases z with
      | point => exact (hz rfl).elim
      | coe x => exact Fortissimo.isOpen_singleton_some x)
  have hc := (countableExtent_iff.1 h E hE.1 hE.2).to_subtype
  let f (x : OmegaOne) : E := ⟨mkSome x ∞, rfl⟩
  have hi : Function.Injective f := fun _ _ he ↦
    Fortissimo.some_injective (congrArg (fun z : E ↦ z.val.val.1) he)
  exact not_countable hi.countable

/-- The top edge of the Thomas plank is a closed discrete set of cardinality continuum. -/
theorem ThomasPlank.exists_closed_discrete_continuum_le :
    ∃ s : Set ThomasPlank, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  let E := {z : ThomasPlank | z.val.2 = ∞}
  have hE := isClosed_isDiscrete_deletedProduct_edge (∞ : OnePoint (WithDiscreteTopology ℝ))
    (∞ : OnePoint ℕ) isClosed_singleton (by
      intro z hz
      obtain ⟨x, rfl⟩ := OnePoint.ne_infty_iff_exists.mp hz
      exact FortSpaces.isOpen_singleton_coe x)
  refine ⟨E, hE.1, hE.2, ?_⟩
  let f (x : WithDiscreteTopology ℝ) : E := ⟨⟨((x : OnePoint _), ∞), by simp⟩, rfl⟩
  have hi : Function.Injective f := fun _ _ he ↦
    OnePoint.coe_injective (congrArg (fun z : E ↦ z.val.val.1) he)
  rw [← Cardinal.mk_real, ← Cardinal.mk_congr (WithTopology.equiv ℝ ⊥)]
  exact Cardinal.mk_le_of_injective hi

end TopologyByExample
