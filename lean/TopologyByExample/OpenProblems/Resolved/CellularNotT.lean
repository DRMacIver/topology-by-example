/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.FamilyRecursion
import TopologyByExample.OpenProblems.Resolved.GoodBlocks

/-!
# A cellular T-point which is not a T-point

An ultrafilter on the natural numbers is a T-point if for every increasing sequence of entourages
with bounded sections it has a member which is thin for the sequence, and a cellular T-point if
this holds for increasing sequences of equivalence relations with bounded classes. Under the
continuum hypothesis there is a cellular T-point which is not a T-point. So the question of
T. Banakh and I. Protasov, *Set-theoretical problems in asymptology*, whether every cellular T-point
is a T-point (TBE-OP-3004) has a negative answer under this hypothesis.

All members of the ultrafilter are large for a sequence of finite graphs with bounded degrees whose
edges cannot be destroyed by few equivalence relations with bounded classes.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CellularNotT

open GoodBlocks FamilyRecursion

/-- A countable family with large finite intersections can be extended by a set which is thin for a
sequence of equivalence relations and is contained in `Z` or disjoint from it. -/
private theorem exists_extension {G : Blocks} {S : Set (Set ℕ)} (hS : S.Countable)
    (hfine : Fine G.Large S) {F : ℕ → Set (ℕ × ℕ)}
    (hF : ∀ n, QagtPartQ3.IsFinitaryEntourage (F n) ∧ QagtPartQ3.IsCellularEntourage (F n))
    (hFm : Monotone F) (Z : Set ℕ) :
    ∃ C, ((∀ n, QagtPartQ3.IsEDiscreteNat (F n) C) ∧ (C ⊆ Z ∨ Disjoint C Z)) ∧
      ∀ G' ⊆ S, G'.Finite → G.Large (C ∩ ⋂₀ G') := by
  obtain ⟨e, he⟩ := (hS.insert Set.univ).exists_eq_range (insert_nonempty _ _)
  let A (k : ℕ) : Set ℕ := ⋂ i ∈ Iic k, e i
  have hA : Antitone A := fun k l hkl ↦ biInter_subset_biInter_left (Iic_subset_Iic.2 hkl)
  have hL (k) : G.Large (A k) := by
    refine (hfine (e '' Iic k ∩ S) inter_subset_right (((finite_Iic k).image e).inter_of_left S)
      ).mono fun x hx ↦ mem_iInter₂.2 fun i hi ↦ ?_
    have h1 : e i ∈ insert Set.univ S := he ▸ mem_range_self i
    rcases h1 with h1 | h1
    · rw [h1]
      exact mem_univ x
    · exact hx _ ⟨mem_image_of_mem e hi, h1⟩
  have hsub {G' : Set (Set ℕ)} (hG : G' ⊆ S) (hfin : G'.Finite) : ∃ k, A k ⊆ ⋂₀ G' := by
    have h1 : G' ⊆ e '' Set.univ := by
      rw [image_univ, ← he]
      exact hG.trans (subset_insert _ _)
    obtain ⟨F, -, hF, rfl⟩ := exists_subset_image_finite_and.1 ⟨G', h1, hfin, rfl⟩
    obtain ⟨k, hk⟩ := hF.bddAbove
    refine ⟨k, fun x hx ↦ ?_⟩
    rintro _ ⟨i, hi, rfl⟩
    exact mem_iInter₂.1 hx i (hk hi)
  obtain ⟨B, hB, hBL⟩ := exists_thin hF hFm hA hL
  have hthin {C : Set ℕ} (hC : C ⊆ B) (n) : QagtPartQ3.IsEDiscreteNat (F n) C :=
    (hB n).subset fun x hx ↦ ⟨hC hx.1, hx.2.imp fun y hy ↦ ⟨hC hy.1, hy.2⟩⟩
  have hfinish {C : Set ℕ} (hC : ∀ k, G.Large (C ∩ A k)) (G') (hG : G' ⊆ S) (hfin : G'.Finite) :
      G.Large (C ∩ ⋂₀ G') := by
    obtain ⟨k, hk⟩ := hsub hG hfin
    exact (hC k).mono (inter_subset_inter_right _ hk)
  by_cases hZ : ∀ k, G.Large (B ∩ Z ∩ A k)
  · exact ⟨B ∩ Z, ⟨hthin inter_subset_left, Or.inl inter_subset_right⟩, hfinish hZ⟩
  · push Not at hZ
    obtain ⟨k₀, hk₀⟩ := hZ
    refine ⟨B \ Z, ⟨hthin sdiff_subset, Or.inr disjoint_sdiff_left⟩, hfinish fun k ↦ ?_⟩
    have h1 : B ∩ A (max k₀ k) ⊆ B ∩ Z ∩ A k₀ ∪ B \ Z ∩ A k := by
      rintro x ⟨hx, hx'⟩
      by_cases h : x ∈ Z
      · exact Or.inl ⟨⟨hx, h⟩, hA (le_max_left _ _) hx'⟩
      · exact Or.inr ⟨⟨hx, h⟩, hA (le_max_right _ _) hx'⟩
    exact ((hBL _).mono h1).or_of_union.resolve_left hk₀

/-- Under the continuum hypothesis there is a cellular T-point which is not a T-point. -/
theorem exists_cellular_not_t (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) : ∃ U : Ultrafilter ℕ,
    QagtPartQ3.IsCellularTPointUltrafilter U ∧ ¬ QagtPartQ3.IsTPointUltrafilter U := by
  classical
  obtain ⟨G⟩ := nonempty_blocks
  have hcard : #OmegaOne = #((ℕ → Set (ℕ × ℕ)) × Set ℕ) := by
    have h1 : #OmegaOne = (ℵ₁ : Cardinal.{0}) := by simp [OmegaOne]
    have h2 : #(ℕ → Set (ℕ × ℕ)) = 𝔠 := by
      rw [← power_def, mk_set, mk_eq_aleph0 (ℕ × ℕ), mk_nat, two_power_aleph0,
        continuum_power_aleph0]
    rw [h1, ← hCH, mk_prod, h2, mk_set, mk_nat, two_power_aleph0, lift_id, continuum_mul_self]
  obtain ⟨e⟩ := Cardinal.eq.1 hcard
  let P (F : ℕ → Set (ℕ × ℕ)) : Prop :=
    (∀ n, QagtPartQ3.IsFinitaryEntourage (F n) ∧ QagtPartQ3.IsCellularEntourage (F n)) ∧ Monotone F
  have hdiag : P fun _ ↦ {p | p.1 = p.2} := by
    refine ⟨fun n ↦ ⟨⟨1, fun x ↦ ?_⟩, fun _ ↦ rfl, fun x y h ↦ Eq.symm h, fun x y z h h' ↦
      Eq.trans h h'⟩, fun _ _ _ ↦ le_rfl⟩
    have h1 : {y | (x, y) ∈ {p : ℕ × ℕ | p.1 = p.2}} = {x} := ext fun y ↦ eq_comm
    have h2 : {y | (y, x) ∈ {p : ℕ × ℕ | p.1 = p.2}} = {x} := ext fun y ↦ Iff.rfl
    rw [h1, h2]
    simp
  obtain ⟨A, hA, hfine⟩ := exists_family (L := G.Large) Blocks.large_univ
    (fun _ _ h h' ↦ h.mono h')
    (P := fun ξ C ↦ (P (e ξ).1 → ∀ n, QagtPartQ3.IsEDiscreteNat ((e ξ).1 n) C) ∧
      (C ⊆ (e ξ).2 ∨ Disjoint C (e ξ).2)) fun S hS hfine ξ ↦ by
      by_cases h : P (e ξ).1
      · obtain ⟨C, hC, hC'⟩ := exists_extension hS hfine h.1 h.2 (e ξ).2
        exact ⟨C, ⟨fun _ ↦ hC.1, hC.2⟩, hC'⟩
      · obtain ⟨C, hC, hC'⟩ := exists_extension hS hfine hdiag.1 hdiag.2 (e ξ).2
        exact ⟨C, ⟨fun h' ↦ (h h').elim, hC.2⟩, hC'⟩
  obtain ⟨U, hU, hUA⟩ := exists_ultrafilter (S := range A)
    (fun G hG hfin ↦ (hfine G hG hfin).nonempty) fun Z ↦ by
      refine ⟨A (e.symm (fun _ ↦ ∅, Z)), mem_range_self _, ?_⟩
      have := (hA (e.symm (fun _ ↦ ∅, Z))).2
      rwa [e.apply_symm_apply] at this
  have hlarge (Z) (hZ : Z ∈ U) : G.Large Z := by
    obtain ⟨C, hC, hCZ⟩ := hUA Z hZ
    have := hfine {C} (singleton_subset_iff.2 hC) (finite_singleton C)
    rw [sInter_singleton] at this
    exact this.mono hCZ
  refine ⟨U, ⟨fun Z hZ ↦ ?_, fun F hF hFm ↦ ?_⟩, fun h ↦ ?_⟩
  · by_contra h
    exact Blocks.not_large_of_finite (mem_cofinite.1 hZ)
      (hlarge _ (Ultrafilter.compl_mem_iff_notMem.2 h))
  · refine ⟨A (e.symm (F, ∅)), hU _ (mem_range_self _), ?_⟩
    have := (hA (e.symm (F, ∅))).1
    rw [e.apply_symm_apply] at this
    exact this ⟨hF, hFm⟩
  · obtain ⟨Z, hZ, hZE⟩ := h.2 G.rel Blocks.finitary_rel Blocks.rel_mono
    obtain ⟨m, hm⟩ := (hlarge Z hZ).exists_not_discrete
    exact hm (hZE m)

/-- TBE-OP-3004 fails under the continuum hypothesis. -/
theorem not_op3004_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ QagtPartQ3.BanakhProtasovCellularTPointIsTPoint := fun h ↦ by
  obtain ⟨U, hU, hT⟩ := exists_cellular_not_t hCH
  exact hT (h U hU)

end TopologyByExample.OpenProblems.Resolved.CellularNotT
