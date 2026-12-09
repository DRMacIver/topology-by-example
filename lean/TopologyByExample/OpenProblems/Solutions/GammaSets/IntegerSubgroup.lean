/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.GammaSets.TowerGammaSet
public import TopologyByExample.OpenProblems.Solutions.GammaSets.Groups

/-!
# Under CH, an `Ω_Γ` subgroup of `ℤ^ℕ` of cardinality `𝔠`

Under CH an `ω₁`-like well order of cardinality `𝔠` indexes a sparse tower `x`
(`TopologyByExample.SparseTower.exists_isSparseTower`), and `T ∪ [ℕ]^{<ω}` is then an `Ω_Γ` subset
of the Cantor space (`TopologyByExample.SelectionPrinciples.omegaGamma_towerSet`, the case of
Orenshtein–Tsaban's Theorem 3.6 needed here). Its image `Y` in `ℤ^ℕ` under the coordinatewise
embedding `Bool → ℤ` is `Ω_Γ`, has cardinality `𝔠` and contains `0`, so the subgroup it generates
is `Ω_Γ` (`TopologyByExample.SelectionPrinciples.omegaGamma_addSubgroupClosure`, after
Orenshtein–Tsaban's Theorem 5.2) and has cardinality `𝔠`
(`TopologyByExample.SelectionPrinciples.exists_omegaGamma_addSubgroup_of_ch`). This is the
argument of Section 5 of Orenshtein–Tsaban, where the weaker hypothesis `𝔭 = 𝔟` is used.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136), Sections 3 and 5.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Cardinal TopologyByExample.SparseTower

namespace TopologyByExample.SelectionPrinciples

/-- The coordinatewise embedding of the Cantor space in `ℤ^ℕ`. -/
def boolToInt (b : ℕ → Bool) : ℕ → ℤ := fun n => if b n then 1 else 0

/-- The embedding `boolToInt` is continuous. -/
theorem continuous_boolToInt : Continuous boolToInt :=
  continuous_pi fun n =>
    (continuous_of_discreteTopology (f := fun b : Bool => if b then (1 : ℤ) else 0)).comp
      (continuous_apply n)

/-- The embedding `boolToInt` is injective. -/
theorem boolToInt_injective : Injective boolToInt := by
  intro a b h
  funext n
  have := congrFun h n
  simp only [boolToInt] at this
  cases ha : a n <;> cases hb : b n <;> simp_all

/-- `#(ℕ → ℤ) = 𝔠`. -/
theorem mk_nat_int : #(ℕ → ℤ) = 𝔠 := by
  rw [← power_def, mk_int, mk_nat, aleph0_power_aleph0]

/-- Under CH there is an additive subgroup of `ℤ^ℕ` of cardinality `𝔠` with `Ω_Γ`. -/
theorem exists_omegaGamma_addSubgroup_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ G : AddSubgroup (ℕ → ℤ), #(G : Set (ℕ → ℤ)) = 𝔠 ∧ OmegaGamma (G : Set (ℕ → ℤ)) := by
  obtain ⟨ι, _, _, hι, hcard⟩ := exists_omegaOneLike
  have : Nonempty ι := by
    by_contra h
    rw [not_nonempty_iff] at h
    rw [mk_eq_zero] at hcard
    exact aleph_pos 1 |>.ne' hcard.symm |>.elim
  obtain ⟨x, hx⟩ := exists_isSparseTower hι (hCH.trans hcard.symm).le
  have hX := omegaGamma_towerSet hι hx
  let Y : Set (ℕ → ℤ) := boolToInt '' towerSet x
  have hY : OmegaGamma Y :=
    hX.of_surjective (f := fun p : towerSet x => (⟨boolToInt p.val, mem_image_of_mem _ p.property⟩ :
      Y)) ((continuous_boolToInt.comp continuous_subtypeVal).subtype_mk _)
      fun y => by
        obtain ⟨z, hz, hzy⟩ := y.property
        exact ⟨⟨z, hz⟩, Subtype.ext hzy⟩
  have h0 : (0 : ℕ → ℤ) ∈ Y := by
    refine ⟨indicatorBool ∅, mem_image_of_mem _ (Or.inl finite_empty), ?_⟩
    funext n
    simp [boolToInt, indicatorBool]
  refine ⟨AddSubgroup.closure Y, le_antisymm ?_ ?_, omegaGamma_addSubgroupClosure hY h0⟩
  · exact (mk_subtype_le _).trans mk_nat_int.le
  · calc 𝔠 = #ι := hCH.trans hcard.symm
      _ = #(range (boolToInt ∘ indicatorBool ∘ x)) :=
        (mk_range_eq _ (boolToInt_injective.comp (indicatorBool_injective.comp hx.injective))).symm
      _ ≤ #Y := mk_le_mk_of_subset (by
          rintro _ ⟨i, rfl⟩
          exact mem_image_of_mem _ (mem_image_of_mem _ (Or.inr (mem_range_self i))))
      _ ≤ _ := mk_le_mk_of_subset AddSubgroup.subset_closure

end TopologyByExample.SelectionPrinciples
