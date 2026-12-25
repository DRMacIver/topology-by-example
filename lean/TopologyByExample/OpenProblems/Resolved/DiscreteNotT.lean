/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DiscreteImages
public import TopologyByExample.OpenProblems.Resolved.FamilyRecursion
public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# A discrete ultrafilter which is not a T-point

Under the continuum hypothesis there is a free ultrafilter on the natural numbers all of whose
members are large, in the sense that for each `k` infinitely many blocks of a fixed size contain
at least `k` points of the set, and such that every injective function to the real line maps some
member onto a discrete set. Since a large set has infinitely many points which are related to
another of its points by the relation "to lie in the same block of size at most `m`", for some `m`,
the ultrafilter is not a T-point. So the continuum hypothesis gives a negative answer to a question
of O. Petrenko and I. Protasov, recorded by T. Banakh and I. Protasov in *Set-theoretical problems in
asymptology* (TBE-OP-3005).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DiscreteNotT

open BlockSystem FamilyRecursion

/-- A countable family with large finite intersections can be extended by a set which has a
locally finite image under `φ` and is contained in `Z` or disjoint from it. -/
theorem exists_extension {S : Set (Set ℕ)} (hS : S.Countable) (hfine : Fine Large S) (φ : ℕ → ℝ)
    (Z : Set ℕ) : ∃ C, ((Function.Injective φ → LocFin φ C) ∧ (C ⊆ Z ∨ Disjoint C Z)) ∧
      ∀ G ⊆ S, G.Finite → Large (C ∩ ⋂₀ G) := by
  obtain ⟨e, he⟩ := (hS.insert Set.univ).exists_eq_range (insert_nonempty _ _)
  let A (k : ℕ) : Set ℕ := ⋂ i ∈ Iic k, e i
  have hA : Antitone A := fun k l hkl ↦ biInter_subset_biInter_left (Iic_subset_Iic.2 hkl)
  have hL (k) : Large (A k) := by
    refine (hfine (e '' Iic k ∩ S) inter_subset_right (((finite_Iic k).image e).inter_of_left S)
      ).mono fun x hx ↦ mem_iInter₂.2 fun i hi ↦ ?_
    have h1 : e i ∈ insert Set.univ S := he ▸ mem_range_self i
    rcases h1 with h1 | h1
    · rw [h1]
      exact mem_univ x
    · exact hx _ ⟨mem_image_of_mem e hi, h1⟩
  have hsub {G : Set (Set ℕ)} (hG : G ⊆ S) (hfin : G.Finite) : ∃ k, A k ⊆ ⋂₀ G := by
    have h1 : G ⊆ e '' Set.univ := by
      rw [image_univ, ← he]
      exact hG.trans (subset_insert _ _)
    obtain ⟨F, -, hF, rfl⟩ := exists_subset_image_finite_and.1 ⟨G, h1, hfin, rfl⟩
    obtain ⟨k, hk⟩ := hF.bddAbove
    refine ⟨k, fun x hx ↦ ?_⟩
    rintro _ ⟨i, hi, rfl⟩
    exact mem_iInter₂.1 hx i (hk hi)
  obtain ⟨B, hB, hBL⟩ : ∃ B, (Function.Injective φ → LocFin φ B) ∧ ∀ k, Large (B ∩ A k) := by
    by_cases hφ : Function.Injective φ
    · obtain ⟨B, hB, h⟩ := exists_locFin_inter hφ hA hL
      exact ⟨B, fun _ ↦ hB, h⟩
    · exact ⟨Set.univ, fun h ↦ absurd h hφ, fun k ↦ by rw [univ_inter]; exact hL k⟩
  have hfinish {C : Set ℕ} (hC : ∀ k, Large (C ∩ A k)) (G) (hG : G ⊆ S) (hfin : G.Finite) :
      Large (C ∩ ⋂₀ G) := by
    obtain ⟨k, hk⟩ := hsub hG hfin
    exact (hC k).mono (inter_subset_inter_right _ hk)
  by_cases hZ : ∀ k, Large (B ∩ Z ∩ A k)
  · exact ⟨B ∩ Z, ⟨fun h ↦ (hB h).mono inter_subset_left, Or.inl inter_subset_right⟩, hfinish hZ⟩
  · push Not at hZ
    obtain ⟨k₀, hk₀⟩ := hZ
    refine ⟨B \ Z, ⟨fun h ↦ (hB h).mono sdiff_subset, Or.inr disjoint_sdiff_left⟩,
      hfinish fun k ↦ ?_⟩
    have h1 : B ∩ A (max k₀ k) ⊆ B ∩ Z ∩ A k₀ ∪ B \ Z ∩ A k := by
      rintro x ⟨hx, hx'⟩
      by_cases h : x ∈ Z
      · exact Or.inl ⟨⟨hx, h⟩, hA (le_max_left _ _) hx'⟩
      · exact Or.inr ⟨⟨hx, h⟩, hA (le_max_right _ _) hx'⟩
    exact ((hBL _).mono h1).or_of_union.resolve_left hk₀

/-- Two points are `n`-related if they are equal or lie in the same block of size at most `n`. -/
def rel (n : ℕ) : Set (ℕ × ℕ) := {p | p.1 = p.2 ∨ blk p.1 = blk p.2 ∧ size (blk p.1) ≤ n}

theorem rel_mono : Monotone rel := fun _ _ h _ hp ↦ hp.imp id fun hp ↦ ⟨hp.1, hp.2.trans h⟩

theorem cellular_rel (n : ℕ) : QagtPartQ3.IsCellularEntourage (rel n) := by
  refine ⟨fun x ↦ Or.inl rfl, fun x y h ↦ ?_, fun x y z h h' ↦ ?_⟩
  · rcases h with h | h
    · exact Or.inl (Eq.symm h)
    · have h1 : blk x = blk y := h.1
      have h2 : size (blk x) ≤ n := h.2
      exact Or.inr ⟨h1.symm, h1 ▸ h2⟩
  rcases h with h | h
  · have h1 : x = y := h
    rwa [h1]
  · rcases h' with h' | h'
    · have h1 : y = z := h'
      rw [← h1]
      exact Or.inr h
    · exact Or.inr ⟨h.1.trans h'.1, h.2⟩

/-- The relations are finitary. -/
theorem finitary_rel (n : ℕ) : QagtPartQ3.IsFinitaryEntourage (rel n) := by
  classical
  have h1 (x : ℕ) : {y | (x, y) ∈ rel n}.Finite ∧ {y | (x, y) ∈ rel n}.ncard ≤ n + 1 := by
    by_cases hx : size (blk x) ≤ n
    · have h2 : {y | (x, y) ∈ rel n} ⊆ {p | blk p = blk x} := fun y hy ↦
        hy.elim (fun h ↦ congrArg blk (Eq.symm h)) fun h ↦ h.1.symm
      exact ⟨(finite_block _).subset h2, (ncard_le_ncard h2 (finite_block _)).trans
        ((ncard_block_le _).trans (hx.trans n.le_succ))⟩
    · have h2 : {y | (x, y) ∈ rel n} ⊆ {x} := fun y hy ↦
        hy.elim (fun h ↦ Eq.symm h) fun h ↦ absurd h.2 hx
      exact ⟨(finite_singleton x).subset h2, (ncard_le_ncard h2).trans (by simp)⟩
  refine ⟨n + 1, fun x ↦ ?_⟩
  have h2 : {y | (y, x) ∈ rel n} = {y | (x, y) ∈ rel n} :=
    ext fun y ↦ ⟨(cellular_rel n).2.1 y x, (cellular_rel n).2.1 x y⟩
  rw [h2]
  exact ⟨(h1 x).1, (h1 x).2, (h1 x).1, (h1 x).2⟩

/-- A large set has infinitely many points which are related to another of its points. -/
theorem Large.exists_not_discrete {A : Set ℕ} (h : Large A) :
    ∃ m, ¬ QagtPartQ3.IsEDiscreteNat (rel m) A := by
  obtain ⟨m, hm⟩ := h 2
  refine ⟨m, fun hfin ↦ hm ((hfin.image blk).subset ?_)⟩
  rintro i ⟨him, s, hs, hsi⟩
  obtain ⟨x, y, hxy, rfl⟩ := Finset.card_eq_two.1 hs
  have hx := hsi x (by simp)
  have hy := hsi y (by simp)
  exact ⟨x, ⟨hx.1, y, hy.1, hxy.symm, Or.inr ⟨hx.2.trans hy.2.symm, by rw [hx.2, him]⟩⟩, hx.2⟩

/-- Under the continuum hypothesis there is a discrete ultrafilter all of whose members are
large. -/
theorem exists_discrete_large (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) : ∃ U : Ultrafilter ℕ,
    QagtPartQ3.IsDiscreteUltrafilter U ∧ ∀ A ∈ U, Large A := by
  have hcard : #OmegaOne = #((ℕ → ℝ) × Set ℕ) := by
    have h1 : #OmegaOne = (ℵ₁ : Cardinal.{0}) := by simp [OmegaOne]
    have h2 : #(ℕ → ℝ) = 𝔠 := by
      rw [← power_def, mk_real, mk_nat, continuum_power_aleph0]
    rw [h1, ← hCH, mk_prod, h2, mk_set, mk_nat, two_power_aleph0, lift_id, continuum_mul_self]
  obtain ⟨e⟩ := Cardinal.eq.1 hcard
  obtain ⟨A, hA, hfine⟩ := exists_family large_univ (fun _ _ h h' ↦ h.mono h')
    (P := fun ξ C ↦ (Function.Injective (e ξ).1 → LocFin (e ξ).1 C) ∧
      (C ⊆ (e ξ).2 ∨ Disjoint C (e ξ).2))
    fun S hS hfine ξ ↦ exists_extension hS hfine (e ξ).1 (e ξ).2
  obtain ⟨U, hU, hUA⟩ := exists_ultrafilter (S := range A)
    (fun G hG hfin ↦ (hfine G hG hfin).nonempty) fun Z ↦ by
      refine ⟨A (e.symm (0, Z)), mem_range_self _, ?_⟩
      have := (hA (e.symm (0, Z))).2
      rwa [e.apply_symm_apply] at this
  have hlarge (Z) (hZ : Z ∈ U) : Large Z := by
    obtain ⟨C, hC, hCZ⟩ := hUA Z hZ
    have := hfine {C} (singleton_subset_iff.2 hC) (finite_singleton C)
    rw [sInter_singleton] at this
    exact this.mono hCZ
  refine ⟨U, ⟨fun Z hZ ↦ ?_, fun φ hφ ↦ ?_⟩, hlarge⟩
  · by_contra h
    exact not_large_of_finite (mem_cofinite.1 hZ)
      (hlarge _ (Ultrafilter.compl_mem_iff_notMem.2 h))
  · refine ⟨A (e.symm (φ, ∅)), hU _ (mem_range_self _), LocFin.isDiscrete ?_⟩
    have := (hA (e.symm (φ, ∅))).1
    rw [e.apply_symm_apply] at this
    exact this hφ

/-- Under the continuum hypothesis there is a discrete ultrafilter which is not even a cellular
T-point. -/
theorem exists_discrete_not_cellular (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) : ∃ U : Ultrafilter ℕ,
    QagtPartQ3.IsDiscreteUltrafilter U ∧ ¬ QagtPartQ3.IsCellularTPointUltrafilter U := by
  obtain ⟨U, hU, hlarge⟩ := exists_discrete_large hCH
  refine ⟨U, hU, fun h ↦ ?_⟩
  obtain ⟨A, hA, hAE⟩ := h.2 rel (fun n ↦ ⟨finitary_rel n, cellular_rel n⟩) rel_mono
  obtain ⟨m, hm⟩ := (hlarge A hA).exists_not_discrete
  exact hm (hAE m)

/-- TBE-OP-3005 fails under the continuum hypothesis. -/
theorem not_op3005_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ QagtPartQ3.BanakhProtasovDiscreteUltrafilterIsTPoint := by
  intro h
  obtain ⟨U, hU, hT⟩ := exists_discrete_not_cellular hCH
  have h1 := h U hU
  exact hT ⟨h1.1, fun E hE hm ↦ h1.2 E (fun n ↦ (hE n).1) hm⟩

end TopologyByExample.OpenProblems.Resolved.DiscreteNotT

end
