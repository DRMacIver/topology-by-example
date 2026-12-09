/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.CTPowers
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# The cardinal `𝔠⁺` and `𝔠` disjoint stationary sets

We provide the set-theoretic input of the Cao–Tomita construction:

* in a well-order of uncountable cofinality without maximum, the elements of the form `γ*`
  (suprema of `ω`-sequences, together with successors) form a stationary set
  (`isStationary_starSet`);
* the well-order `CTK` of order type `𝔠⁺` is regular with initial segments of size at most `𝔠`
  (`mk_Iic_le`), and it carries a family of `𝔠` pairwise disjoint stationary sets of elements of
  the form `γ*`, indexed by `ℕ → ℕ` (`exists_disjoint_stationary`).

The second item is Ulam's matrix argument, a standard fact recalled without proof by
J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers and the Vietoris topology*,
Proc. Amer. Math. Soc. 135 (2007), §3 (read directly), who split the ordinals of countable
cofinality below `𝔠⁺` into `𝔠⁺` disjoint stationary sets. We prove the weaker statement needed:
fix injections `e_α : [0, α) → ℕ^ℕ`; for each `ξ`, some cell
`U(ξ, η) = {α ∈ S | ξ < α, e_α ξ = η}` is stationary; by pigeonhole `𝔠` of the `ξ` share the same
`η`, and their cells are pairwise disjoint.

Part of this file is adapted from the library's `TopologyByExample.Theorems.StationaryOrdinal`
(written by Codex, OpenAI's AI model, working under the direction of David R. MacIver), where the
corresponding lemmas are private and stated for a different cardinal, so they cannot be imported:
the basic facts about the well-order `CTK` (its cofinality, `NoMaxOrder`, the size of initial
segments) and the Ulam-matrix argument of `exists_disjoint_stationary` (the injections of initial
segments, the stationary cells and the pigeonhole step).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Order Function

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

section General

variable {K : Type*} [LinearOrder K] [WellFoundedLT K] [NoMaxOrder K] [Nonempty K]

/-- The elements of the form `γ*` form a stationary set. -/
theorem isStationary_starSet (hK : ℵ₀ < cof K) : IsStationary (StarSet K) := by
  intro C hC
  have hnext : ∀ a : K, ∃ b ∈ C, a < b := fun a => by
    obtain ⟨a', ha'⟩ := exists_gt a
    obtain ⟨b, hb, hab⟩ := hC.isCofinal a'
    exact ⟨b, hb, ha'.trans_le hab⟩
  choose g hgC hg using hnext
  let c : ℕ → K := fun k => g^[k + 1] (Classical.arbitrary K)
  have hcC : ∀ k, c k ∈ C := fun k => by
    simp only [c, iterate_succ_apply']
    exact hgC _
  have hcs : ∀ k, c k < c (k + 1) := fun k => by
    simp only [c, iterate_succ_apply' g (k + 1)]
    exact hg _
  have hbdd : BddAbove (range c) := by
    refine .of_not_isCofinal fun h => (cof_le h).not_gt (hK.trans_le' ?_)
    simpa using mk_range_le_lift (f := c)
  obtain ⟨δ, hδ⟩ := exists_isLUB_of_bddAbove hbdd
  refine ⟨δ, ⟨c, fun k => (hcs k).trans_le (hδ.1 ⟨k + 1, rfl⟩), fun β hβ => ?_⟩,
    hC.isLUB_mem (by rintro _ ⟨k, rfl⟩; exact hcC k) (range_nonempty _) hδ⟩
  by_contra hne
  simp only [not_exists, not_le] at hne
  exact (hδ.2 (by rintro _ ⟨k, rfl⟩; exact (hne k).le)).not_gt hβ

end General

/-- The well-ordered type of order type `𝔠⁺`. -/
abbrev CTK : Type := (succ 𝔠 : Cardinal.{0}).ord.ToType

theorem isRegular_succ_continuum : (succ 𝔠 : Cardinal.{0}).IsRegular :=
  isRegular_succ aleph0_le_continuum

instance : Nonempty CTK := Cardinal.nonempty_ord_toType isRegular_succ_continuum.ne_zero

theorem cof_CTK : Order.cof CTK = succ 𝔠 :=
  (Ordinal.cof_toType _).trans isRegular_succ_continuum.cof_ord

theorem mk_CTK : #CTK = succ 𝔠 := by simp [CTK]

instance : IsRegularCardinalOrder CTK where
  type_lt_le_ord_cof := by rw [cof_CTK, Ordinal.type_toType]

theorem aleph0_lt_cof_CTK : ℵ₀ < Order.cof CTK := by
  rw [cof_CTK]
  exact aleph0_lt_continuum.trans (lt_succ _)

instance : NoMaxOrder CTK where
  exists_gt a := by
    by_contra! h
    have hc : Order.cof CTK = 1 := Order.cof_eq_one_iff.mpr ⟨a, h⟩
    exact (aleph0_lt_cof_CTK.trans_le (by rw [hc]; exact one_le_aleph0)).false

/-- Initial segments of `𝔠⁺` have cardinality at most `𝔠`. -/
theorem mk_Iic_le (ρ : CTK) : #(Iic ρ) ≤ 𝔠 := by
  have h := Cardinal.mk_Iic_lt ρ (by rw [mk_CTK, Ordinal.type_toType])
    (by rw [mk_CTK]; exact aleph0_le_continuum.trans (le_succ _))
  rw [mk_CTK] at h
  exact lt_succ_iff.mp h

theorem mk_Iic_lt_cof (ρ : CTK) : #(Iic ρ) < Order.cof CTK := by
  rw [cof_CTK]
  exact (mk_Iic_le ρ).trans_lt (lt_succ _)

theorem mk_nat_arrow_nat : #(ℕ → ℕ) = 𝔠 := by simp [aleph0_power_aleph0]

/-- **Ulam splitting.** There are `𝔠` pairwise disjoint stationary subsets of `𝔠⁺` consisting of
elements of the form `γ*`, indexed by `ℕ → ℕ`. -/
theorem exists_disjoint_stationary : ∃ A : (ℕ → ℕ) → Set CTK,
    Pairwise (Disjoint on A) ∧ (∀ z, IsStationary (A z)) ∧ ∀ z, A z ⊆ StarSet CTK := by
  have hK' : Order.cof CTK ≠ ℵ₀ := aleph0_lt_cof_CTK.ne'
  let S := StarSet CTK
  have hS : IsStationary S := isStationary_starSet aleph0_lt_cof_CTK
  have hcode : ∀ α : CTK, Nonempty (Iio α ↪ (ℕ → ℕ)) := fun α => by
    rw [← Cardinal.le_def, mk_nat_arrow_nat]
    exact (mk_le_mk_of_subset Iio_subset_Iic_self).trans (mk_Iic_le α)
  let code : ∀ α : CTK, Iio α ↪ (ℕ → ℕ) := fun α => (hcode α).some
  let U : CTK → (ℕ → ℕ) → Set CTK := fun ξ η => {α | α ∈ S ∧ ∃ h : ξ < α, code α ⟨ξ, h⟩ = η}
  have hU : ∀ ξ, ∃ η, IsStationary (U ξ η) := by
    intro ξ
    have h1 : IsStationary (S ∩ Ioi ξ) := fun t ht => by
      obtain ⟨α, hαS, hαt, hαξ⟩ := hS (ht.inter_Ioi ξ)
      exact ⟨α, ⟨hαS, hαξ⟩, hαt⟩
    have hcover : S ∩ Ioi ξ ⊆ ⋃ η, U ξ η := fun α hα =>
      mem_iUnion.2 ⟨code α ⟨ξ, hα.2⟩, hα.1, hα.2, rfl⟩
    refine (isStationary_iUnion_iff hK' ?_).1 (h1.mono hcover)
    rw [lift_id, lift_id, mk_nat_arrow_nat, cof_CTK]
    exact lt_succ _
  choose η hη using hU
  have hfiber : ∃ η₀, 𝔠 ≤ #(η ⁻¹' {η₀}) := by
    by_contra h
    simp only [not_exists, not_le] at h
    have := mk_le_mk_mul_of_mk_preimage_le η fun b => (h b).le
    rw [mk_CTK, mk_nat_arrow_nat, continuum_mul_self] at this
    exact (lt_succ 𝔠).not_ge this
  obtain ⟨η₀, hη₀⟩ := hfiber
  rw [← mk_nat_arrow_nat, Cardinal.le_def] at hη₀
  obtain ⟨ι⟩ := hη₀
  refine ⟨fun z => U (ι z) η₀, fun z z' hzz' => ?_, fun z => ?_, fun z α hα => hα.1⟩
  · refine Set.disjoint_left.2 fun α ⟨_, h, hα⟩ ⟨_, h', hα'⟩ => hzz' (ι.injective ?_)
    have := code α |>.injective (hα.trans hα'.symm)
    have h2 : (ι z).val = (ι z').val := congrArg (fun x : Iio α => x.val) this
    exact Subtype.ext h2
  · have h : η (ι z) = η₀ := (ι z).property
    simpa [h] using hη (ι z)

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire
