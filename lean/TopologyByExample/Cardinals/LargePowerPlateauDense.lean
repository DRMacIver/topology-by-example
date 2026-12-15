/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesCore
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Large Lindelöf degree at small character in a separable space

In a separable binary cube retain a countable dense set and a prescribed
number of points. At each point refine neighbourhoods by discarding all other
points outside the dense set. The refinement preserves the character bound
and separability. Each point outside the dense set then needs its own member
of a suitable open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals

namespace PlateauDense

variable {X : Type}

/-- A point of the refinement retaining only itself and points of D nearby. -/
@[ext] structure Point (D : Set X) where
  /-- The original point. -/
  val : X

variable [TopologicalSpace X] {D : Set X}

/-- At x retain the ambient neighbourhood inside D as well as x itself. -/
def cut (x : Point D) (V : Set X) := insert x (Point.val ⁻¹' (V ∩ D))

instance : TopologicalSpace (Point D) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x.val ∈ V ∧ cut x V ⊆ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter _ _ hU hW x hx := by
    obtain ⟨V, hv, hxv, hvs⟩ := hU x hx.1
    obtain ⟨Z, hz, hxz, hzs⟩ := hW x hx.2
    refine ⟨V ∩ Z, hv.inter hz, ⟨hxv, hxz⟩, ?_⟩
    rintro y (rfl | ⟨⟨hy, hy'⟩, hd⟩)
    · exact hx
    exact ⟨hvs (Or.inr ⟨hy, hd⟩), hzs (Or.inr ⟨hy', hd⟩)⟩
  isOpen_sUnion F hF x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨V, hv, hxv, hvs⟩ := hF U hu x hxu
    exact ⟨V, hv, hxv, hvs.trans (subset_sUnion_of_mem hu)⟩

theorem open_iff {U : Set (Point D)} : IsOpen U ↔
    ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x.val ∈ V ∧ cut x V ⊆ U := Iff.rfl

theorem open_cut (x : Point D) {V : Set X} (hv : IsOpen V) (hx : x.val ∈ V) :
    IsOpen (cut x V) := by
  refine open_iff.mpr fun y hy ↦ ⟨V, hv, ?_, ?_⟩
  · exact hy.elim (fun e ↦ e.symm ▸ hx) fun h ↦ h.1
  · rintro z (rfl | hz)
    · exact hy
    exact Or.inr hz

instance [T2Space X] : T2Space (Point D) := by
  refine T2Space.of_injective_continuous (f := Point.val)
    (fun _ _ h ↦ Point.ext h) (continuous_def.mpr ?_)
  intro V hv
  refine open_iff.mpr fun x hx ↦ ⟨V, hv, hx, ?_⟩
  rintro y (rfl | hy)
  · exact hx
  exact hy.1

theorem character_le (D : Set X) : character (Point D) ≤ character X := by
  refine (character_le_iff (aleph0_le_character X)).mpr fun x ↦ ?_
  obtain ⟨B, ho, hb, hc⟩ := (character_le_iff (aleph0_le_character X)).mp le_rfl x.val
  refine ⟨cut x '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨open_cut x (ho _ hv).1 (ho _ hv).2, Or.inl rfl⟩
  · intro U hu hx
    obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp hu x hx
    obtain ⟨W, hw, hwv⟩ := hb V hv hxv
    refine ⟨cut x W, mem_image_of_mem _ hw, fun y hy ↦ hvs ?_⟩
    exact hy.imp_right fun h ↦ ⟨hwv h.1, h.2⟩

theorem density_eq (hd : Dense D) (hD : #D ≤ ℵ₀) : density (Point D) = ℵ₀ := by
  refine le_antisymm ((density_le_iff le_rfl).mpr
    ⟨Point.mk '' D, ?_, mk_image_le.trans hD⟩) (aleph0_le_density _)
  rw [dense_iff_inter_open]
  rintro U ho ⟨x, hx⟩
  obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp ho x hx
  obtain ⟨z, hz, hzd⟩ := hd.inter_open_nonempty V hv ⟨_, hxv⟩
  exact ⟨⟨z⟩, hvs (Or.inr ⟨hz, hzd⟩), z, hzd, rfl⟩

theorem le_lindelofDegree (hD : #D ≤ ℵ₀) : #X ≤ lindelofDegree (Point D) := by
  let U : Point D → Set (Point D) := fun x ↦ cut x univ
  have hu (x : Point D) : IsOpen (U x) := open_cut x isOpen_univ trivial
  have hcov : (⋃ x, U x) = Set.univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, Or.inl rfl⟩
  obtain ⟨J, hj, hJ⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl hu hcov
  simp only [lift_id] at hj
  have hsub : (univ : Set X) ⊆ D ∪ Point.val '' J := by
    intro x _
    have hmem : (⟨x⟩ : Point D) ∈ ⋃ j ∈ J, U j := hJ.symm ▸ mem_univ _
    obtain ⟨j, hjJ, h⟩ := mem_iUnion₂.mp hmem
    exact h.elim (fun he ↦ Or.inr ⟨j, hjJ, congrArg Point.val he.symm⟩) fun hx ↦ Or.inl hx.2
  rw [← mk_univ (α := X)]
  refine (mk_le_mk_of_subset hsub).trans ((mk_union_le _ _).trans ?_)
  exact (add_le_add (hD.trans (aleph0_le_lindelofDegree _)) (mk_image_le.trans hj)).trans
    (add_eq_self (aleph0_le_lindelofDegree _)).le

end PlateauDense

open PlateauDense in
/-- Prescribe the size and Lindelöf degree together, leaving character at
any chosen infinite cardinal up to the continuum. -/
theorem exists_plateauDense {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (hc : θ ≤ 𝔠)
    (hμ : θ < μ) (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, μ, μ, θ, μ] := by
  have hω := hθ.trans hμ.le
  have : Infinite (CantorCube θ) := CantorCube.infinite hθ
  have hmk : μ ≤ #(CantorCube θ) := by
    rw [← card_eq_mk, CantorCube.card_eq hθ]
    exact hs
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp hmk
  obtain ⟨D, hd, hD⟩ := (density_le_iff le_rfl).mp
    (CantorCube.density_le_of_le_two_pow le_rfl (hc.trans two_power_aleph0.ge))
  let Y := D ∪ A
  let E : Set Y := Subtype.val ⁻¹' D
  have he : Dense E := by
    rw [dense_iff_inter_open]
    rintro W hw ⟨x, hx⟩
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hw
    obtain ⟨y, hy, hyd⟩ := hd.inter_open_nonempty V hv ⟨x.val, hx⟩
    exact ⟨⟨y, Or.inl hyd⟩, hy, hyd⟩
  have hE : #E ≤ ℵ₀ := by
    rw [← mk_image_eq_of_injOn _ E Subtype.val_injective.injOn]
    exact (mk_le_mk_of_subset (image_preimage_subset _ _)).trans hD
  have hY : #Y = μ := by
    refine le_antisymm ((mk_union_le _ _).trans ?_)
      (hA.ge.trans (mk_le_mk_of_subset subset_union_right))
    exact (add_le_add (hD.trans hω) hA.le).trans (add_eq_self hω).le
  let e : Point E ≃ Y := ⟨Point.val, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have hm := (mk_congr e).trans hY
  have : Infinite (Point E) := aleph0_le_mk_iff.mp (hm.symm ▸ hω)
  have hcard := (card_eq_mk (Point E)).trans hm
  have hd' := density_eq he hE
  have hcell := le_antisymm ((cellularity_le_density _).trans hd'.le) (aleph0_le_cellularity _)
  have hL := le_antisymm ((lindelofDegree_le_card _).trans hcard.le)
    (hY.ge.trans (le_lindelofDegree hE))
  have hχ := (character_le E).trans ((character_subtype_le Y).trans (CantorCube.character_eq hθ).le)
  have hw := le_antisymm ((weight_le_max_card_character _).trans
    (max_le hcard.le (hχ.trans hμ.le))) (hL.ge.trans (lindelofDegree_le_weight _))
  refine ⟨Point E ⊕ CountableDenseCube θ hc, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, hcell, hd', hw, hL, hχ, hcard, hω, hμ.le,
    CountableDenseCube.cellularity_eq hc, CountableDenseCube.density_eq hc,
    CountableDenseCube.weight_eq hθ hc, CountableDenseCube.lindelofDegree_eq hc,
    CountableDenseCube.character_eq hθ hc, CountableDenseCube.card_eq hc]

assert_standard_axioms exists_plateauDense

end TopologyByExample.Cardinals
