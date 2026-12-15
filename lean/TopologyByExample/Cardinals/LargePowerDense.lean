/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesFrontier
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A separable space with prescribed large Lindelöf degree

In a Katětov refinement retain the countable dense set and a prescribed
number of points. Each point outside the dense set requires its own
member of a suitable open cover. The weight is then forced by the
Lindelöf degree and the character bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals

private theorem density_of_dense_subset {X : Type} [TopologicalSpace X] {D Y : Set X}
    (hd : Dense D) (hD : #D ≤ ℵ₀) (hs : D ⊆ Y) : density Y = ℵ₀ := by
  let E : Set Y := Subtype.val ⁻¹' D
  have hE : Dense E := by
    rw [dense_iff_inter_open]
    rintro W hw ⟨x, hx⟩
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hw
    obtain ⟨y, hy, hyd⟩ := hd.inter_open_nonempty V hv ⟨x.val, hx⟩
    exact ⟨⟨y, hs hyd⟩, hy, hyd⟩
  have he : #E ≤ ℵ₀ := by
    rw [← mk_image_eq_of_injOn _ E Subtype.val_injective.injOn]
    exact (mk_le_mk_of_subset (image_preimage_subset _ _)).trans hD
  exact le_antisymm ((density_le_of_dense hE).trans (max_le le_rfl he)) (aleph0_le_density _)

private theorem mk_subtype_le_lindelofDegree {X : Type} [TopologicalSpace X] {D : Set X}
    (hD : #D ≤ ℵ₀) (ho : ∀ x, IsOpen (insert x D)) (Y : Set X) :
    #Y ≤ lindelofDegree Y := by
  let U : Y → Set Y := fun x ↦ Subtype.val ⁻¹' insert x.val D
  have hu (x : Y) : IsOpen (U x) := (ho x.val).preimage continuous_subtypeVal
  have hcov : (⋃ x, U x) = Set.univ := eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, Or.inl rfl⟩
  obtain ⟨J, hj, hJ⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl hu hcov
  simp only [lift_id] at hj
  have hsub : Y ⊆ D ∪ Subtype.val '' J := by
    intro x hx
    have hmem : (⟨x, hx⟩ : Y) ∈ ⋃ j ∈ J, U j := hJ.symm ▸ mem_univ _
    obtain ⟨j, hjJ, h⟩ := mem_iUnion₂.mp hmem
    exact h.elim (fun he ↦ Or.inr ⟨j, hjJ, he.symm⟩) Or.inl
  refine (mk_le_mk_of_subset hsub).trans ((mk_union_le _ _).trans ?_)
  exact (add_le_add (hD.trans (aleph0_le_lindelofDegree Y)) (mk_image_le.trans hj)).trans
    (add_eq_self (aleph0_le_lindelofDegree Y)).le

/-- Intermediate Lindelöf degree and weight at density ℵ₀ and character continuum. -/
theorem exists_wideDense {μ : Cardinal.{0}} (hμ : 𝔠 < μ) (hs : μ ≤ 2 ^ (𝔠 : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, μ, μ, 𝔠, μ] := by
  have hc : (ℵ₀ : Cardinal.{0}) ≤ 𝔠 := aleph0_le_continuum
  have hω := hc.trans hμ.le
  have : Infinite (KatetovDenseSig ℵ₀) := KatetovDenseSig.infinite le_rfl
  have hmk : μ ≤ #(KatetovDenseSig ℵ₀) := by
    rw [← card_eq_mk, KatetovDenseSig.card_eq le_rfl, two_power_aleph0]
    exact hs
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp hmk
  let D := KatetovDenseSig.mk '' sigCantDenseSet ℵ₀
  have hD : #D ≤ ℵ₀ := mk_image_le.trans (sigCantDenseSet_mk_le le_rfl)
  have ho (x : KatetovDenseSig ℵ₀) : IsOpen (insert x D) := by
    rw [KatetovDenseSig.isOpen_iff]
    refine ⟨?_, fun _ _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun y hy ↦ Or.inr ⟨y, hy.2, rfl⟩⟩⟩
    have he : (Subtype.val : sigCantDenseSet ℵ₀ → KatetovDenseSig.Base ℵ₀) ⁻¹'
        (KatetovDenseSig.mk ⁻¹' insert x D) = Set.univ :=
      eq_univ_of_forall fun y ↦ Or.inr ⟨y.val, y.property, rfl⟩
    rw [he]
    exact isOpen_univ
  let Y := D ∪ A
  have hY : #Y = μ := by
    refine le_antisymm ((mk_union_le _ _).trans ?_)
      (hA.ge.trans (mk_le_mk_of_subset subset_union_right))
    exact (add_le_add (hD.trans hω) hA.le).trans (add_eq_self hω).le
  have : Infinite Y := aleph0_le_mk_iff.mp (hY.symm ▸ hω)
  have hcard := (card_eq_mk Y).trans hY
  have hd : density Y = ℵ₀ :=
    density_of_dense_subset (KatetovDenseSig.dense_mk_denseSet _) hD subset_union_left
  have hcell := le_antisymm ((cellularity_le_density Y).trans hd.le) (aleph0_le_cellularity Y)
  have hL : lindelofDegree Y = μ := le_antisymm ((lindelofDegree_le_card _).trans hcard.le)
    (hY.ge.trans (mk_subtype_le_lindelofDegree hD ho Y))
  have hχ : character Y ≤ 𝔠 :=
    (character_subtype_le Y).trans ((KatetovDenseSig.character_eq le_rfl).trans two_power_aleph0).le
  have hw : weight Y = μ :=
    le_antisymm ((weight_le_max_card_character _).trans (max_le hcard.le (hχ.trans hμ.le)))
      (hL.ge.trans (lindelofDegree_le_weight _))
  have : Infinite (CountableDenseCube (𝔠 : Cardinal.{0}) le_rfl) :=
    CountableDenseCube.infinite hc le_rfl
  refine ⟨Y ⊕ CountableDenseCube (𝔠 : Cardinal.{0}) le_rfl, inferInstance, inferInstance,
    inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, hcell, hd, hw, hL, hχ, hcard, hω, hμ.le,
    CountableDenseCube.cellularity_eq le_rfl, CountableDenseCube.density_eq le_rfl,
    CountableDenseCube.weight_eq hc le_rfl, CountableDenseCube.lindelofDegree_eq le_rfl,
    CountableDenseCube.character_eq hc le_rfl, CountableDenseCube.card_eq le_rfl]

assert_standard_axioms exists_wideDense

end TopologyByExample.Cardinals
