/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Filter.Finite
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The ultrafilter–cocountable topology on `ℕ ⊕ ℝ`

We construct a topological space on `Space = ℕ ⊕ ℝ` from a fixed nonprincipal ultrafilter `p`
on `ℕ`:
a set `U ⊆ ℕ ⊕ ℝ` is open iff either `U` misses `Sum.inr '' ℝ` (so every subset of `ℕ` is open)
or `Sum.inr ⁻¹' U` has countable complement in `ℝ` and `Sum.inl ⁻¹' U ∈ p`.
* **Sequentially discrete:** points of `ℕ` are isolated; any sequence converging to `Sum.inr r`
  can visit `Sum.inr '' (ℝ \ {r})` only finitely often (by the cocountable condition on `ℝ`) and
  can visit `Sum.inl '' ℕ` only finitely often (by nonprincipality and ultrafilter splitting).
* **Not countable dense homogeneous:** `D₁ = range Sum.inl` and `D₂ = insert (Sum.inr 0) D₁` are
  both countable dense subsets of `Space`, yet every point of `D₁` is isolated while `Sum.inr 0` is
  not.
* **No countable dispersion set:** for any countable `D ⊆ Space`, `Dᶜ ∩ range Sum.inr` is
  uncountable and hyperconnected (any two open sets meeting `range Sum.inr` meet
  `Dᶜ ∩ range Sum.inr`), hence a nontrivial connected subset of `Dᶜ`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. It was factored out of
`OpenProblems.Solutions.TbeOp11145` by Antigravity working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterCocountableSum

/-- The carrier `ℕ ⊕ ℝ` of the ultrafilter–cocountable sum. -/
abbrev Space : Type := ℕ ⊕ ℝ

/-- A fixed nonprincipal ultrafilter on `ℕ`. -/
noncomputable def ultrafilter : Ultrafilter ℕ := Ultrafilter.of cofinite

private theorem ultrafilter_le_cofinite : (ultrafilter : Filter ℕ) ≤ cofinite :=
  Ultrafilter.of_le cofinite

/-- The ultrafilter–cocountable topology on `ℕ ⊕ ℝ`. -/
@[instance_reducible]
def topology : TopologicalSpace Space where
  IsOpen U := Sum.inr ⁻¹' U = ∅ ∨ ((Sum.inr ⁻¹' U)ᶜ.Countable ∧ Sum.inl ⁻¹' U ∈ ultrafilter)
  isOpen_univ := Or.inr ⟨by simp, univ_mem⟩
  isOpen_inter U V hU hV := by
    rcases hU with hU | ⟨hUc, hUp⟩
    · left; rw [preimage_inter, hU, empty_inter]
    · rcases hV with hV | ⟨hVc, hVp⟩
      · left; rw [preimage_inter, hV, inter_empty]
      · right
        refine ⟨?_, inter_mem hUp hVp⟩
        rw [preimage_inter, compl_inter]
        exact hUc.union hVc
  isOpen_sUnion S hS := by
    by_cases h : ∀ U ∈ S, Sum.inr ⁻¹' U = ∅
    · left
      ext r
      simp only [mem_preimage, mem_sUnion, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro U hUS hr
      have : r ∈ Sum.inr ⁻¹' U := hr
      rw [h U hUS] at this
      exact this
    · push Not at h
      obtain ⟨U, hUS, hUne⟩ := h
      rcases hS U hUS with hU | ⟨hUc, hUp⟩
      · exact absurd hU hUne.ne_empty
      · right
        have hsub : U ⊆ ⋃₀ S := subset_sUnion_of_mem hUS
        refine ⟨hUc.mono (compl_subset_compl.2 (preimage_mono hsub)),
          mem_of_superset hUp (preimage_mono hsub)⟩

private local instance instTopSpace : TopologicalSpace Space := topology

private theorem isOpen_singleton_inl (n : ℕ) : IsOpen ({Sum.inl n} : Set Space) := by
  left
  ext r
  simp

private theorem isOpen_compl_inl_of_mem (A : Set ℕ) (hA : Aᶜ ∈ ultrafilter) :
    IsOpen ((Sum.inl '' A)ᶜ : Set Space) := by
  right
  refine ⟨?_, ?_⟩
  · have : (Sum.inr : ℝ → Space) ⁻¹' ((Sum.inl : ℕ → Space) '' A)ᶜ = univ := by ext r; simp
    rw [this, compl_univ]
    exact countable_empty
  · have : (Sum.inl : ℕ → Space) ⁻¹' ((Sum.inl : ℕ → Space) '' A)ᶜ = Aᶜ := by ext n; simp
    rw [this]
    exact hA

private theorem isOpen_compl_inr_of_countable (S : Set ℝ) (hS : S.Countable) :
    IsOpen ((Sum.inr '' S)ᶜ : Set Space) := by
  right
  refine ⟨?_, ?_⟩
  · have : (Sum.inr : ℝ → Space) ⁻¹' ((Sum.inr : ℝ → Space) '' S)ᶜ = Sᶜ := by ext r; simp
    rw [this, compl_compl]
    exact hS
  · have : (Sum.inl : ℕ → Space) ⁻¹' ((Sum.inr : ℝ → Space) '' S)ᶜ = univ := by ext n; simp
    rw [this]
    exact univ_mem

/-- The ultrafilter–cocountable topology on `ℕ ⊕ ℝ` is sequentially discrete. -/
theorem sequentiallyDiscreteSpace : @SequentiallyDiscreteSpace Space topology := by
  refine ⟨fun u x hu ↦ ?_⟩
  cases x with
  | inl n =>
    exact hu.eventually ((isOpen_singleton_inl n).mem_nhds rfl)
  | inr r =>
    -- First rule out visiting `Sum.inr '' (ℝ \ {r})` infinitely often.
    let S : Set ℝ := (Sum.inr ⁻¹' range u) \ {r}
    have hS_cnt : S.Countable :=
      ((countable_range u).preimage Sum.inr_injective).mono sdiff_subset
    have hU₁ : IsOpen ((Sum.inr '' S)ᶜ : Set Space) := isOpen_compl_inr_of_countable S hS_cnt
    have hrU₁ : Sum.inr r ∈ ((Sum.inr '' S)ᶜ : Set Space) := by
      simp [S]
    have hev₁ : ∀ᶠ k in atTop, u k ∈ ((Sum.inr '' S)ᶜ : Set Space) :=
      hu.eventually (hU₁.mem_nhds hrU₁)
    -- Next rule out visiting `Sum.inl '' ℕ` infinitely often.
    have hev₂ : ∀ᶠ k in atTop, u k ∉ range (Sum.inl : ℕ → Space) := by
      by_contra hnot
      rw [Filter.not_eventually] at hnot
      -- First check whether some single `m : ℕ` is visited frequently.
      by_cases hsingle : ∃ m : ℕ, ∃ᶠ k in atTop, u k = Sum.inl m
      · obtain ⟨m, hm⟩ := hsingle
        have hopen : IsOpen ((Sum.inl '' {m})ᶜ : Set Space) :=
          isOpen_compl_inl_of_mem {m}
            (ultrafilter_le_cofinite (finite_singleton m).compl_mem_cofinite)
        have hevm : ∀ᶠ k in atTop, u k ∈ ((Sum.inl '' {m})ᶜ : Set Space) :=
          hu.eventually (hopen.mem_nhds (by simp))
        obtain ⟨k, hk1, hk2⟩ := (hm.and_eventually hevm).exists
        exact hk2 ⟨m, rfl, hk1.symm⟩
      · push Not at hsingle
        have havoid : ∀ F : Finset ℕ, ∀ᶠ k in atTop, ∀ m ∈ F, u k ≠ Sum.inl m := fun F ↦
          (Filter.eventually_all_finset F).2 (fun m _ ↦ hsingle m)
        have hstep : ∀ (N : ℕ) (F : Finset ℕ),
            ∃ k ≥ N, ∃ m ∉ F, u k = Sum.inl m := fun N F ↦ by
          have hfreq : ∃ᶠ k in atTop,
              ¬u k ∉ range (Sum.inl : ℕ → Space) ∧ (∀ m ∈ F, u k ≠ Sum.inl m) :=
            hnot.and_eventually (havoid F)
          obtain ⟨k, hkN, hmem, hne⟩ := (Filter.frequently_atTop.1 hfreq) N
          obtain ⟨m, hm⟩ := not_not.1 hmem
          refine ⟨k, hkN, m, fun hmF ↦ hne m hmF hm.symm, hm.symm⟩
        let build : ℕ → ℕ × ℕ × Finset ℕ :=
          Nat.rec
            (let h0 := hstep 0 ∅
             let k0 := Classical.choose h0
             let m0 := Classical.choose (Classical.choose_spec h0).2
             (k0, m0, {m0}))
            (fun _ prev ↦
              let hi := hstep (prev.1 + 1) prev.2.2
              let ki := Classical.choose hi
              let mi := Classical.choose (Classical.choose_spec hi).2
              (ki, mi, insert mi prev.2.2))
        have hbuild_u : ∀ i, u (build i).1 = Sum.inl (build i).2.1 := fun i ↦ by
          cases i with
          | zero => exact (Classical.choose_spec (Classical.choose_spec (hstep 0 ∅)).2).2
          | succ j =>
            exact (Classical.choose_spec
              (Classical.choose_spec (hstep ((build j).1 + 1) (build j).2.2)).2).2
        have hbuild_k_mono : ∀ i, (build i).1 < (build (i + 1)).1 := fun i ↦
          Nat.lt_of_succ_le (Classical.choose_spec (hstep ((build i).1 + 1) (build i).2.2)).1
        have hbuild_k_ge : ∀ i, i ≤ (build i).1 := fun i ↦ by
          induction i with
          | zero => exact Nat.zero_le _
          | succ j ih => exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (hbuild_k_mono j))
        have hbuild_mem : ∀ i j, i ≤ j → (build i).2.1 ∈ (build j).2.2 := fun i j hij ↦ by
          induction j, hij using Nat.le_induction with
          | base =>
            cases i with
            | zero => exact Finset.mem_singleton_self _
            | succ k => exact Finset.mem_insert_self _ _
          | succ j _ ih => exact Finset.mem_insert_of_mem ih
        have hbuild_notMem : ∀ i, (build (i + 1)).2.1 ∉ (build i).2.2 := fun i ↦
          (Classical.choose_spec
            (Classical.choose_spec (hstep ((build i).1 + 1) (build i).2.2)).2).1
        have hbuild_m_inj : Function.Injective (fun i ↦ (build i).2.1) := by
          intro i j hij
          dsimp only at hij
          by_contra hne
          rcases lt_or_gt_of_ne hne with hlt | hgt
          · have h1 := hbuild_mem i (j - 1) (Nat.le_sub_one_of_lt hlt)
            have h2 := hbuild_notMem (j - 1)
            rw [Nat.sub_add_cancel (Nat.pos_of_ne_zero (by omega)), ← hij] at h2
            exact h2 h1
          · have h1 := hbuild_mem j (i - 1) (Nat.le_sub_one_of_lt hgt)
            have h2 := hbuild_notMem (i - 1)
            rw [Nat.sub_add_cancel (Nat.pos_of_ne_zero (by omega)), hij] at h2
            exact h2 h1
        let E : Set ℕ := range (fun i ↦ (build (2 * i)).2.1)
        let O : Set ℕ := range (fun i ↦ (build (2 * i + 1)).2.1)
        have hEO : Disjoint E O := by
          refine disjoint_left.2 ?_
          rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
          dsimp only at hj
          have := hbuild_m_inj (a₁ := 2 * j + 1) (a₂ := 2 * i) hj
          omega
        by_cases hE : E ∈ ultrafilter
        · have hOc : Oᶜ ∈ ultrafilter := mem_of_superset hE hEO.subset_compl_right
          have hevO : ∀ᶠ k in atTop, u k ∈ ((Sum.inl '' O)ᶜ : Set Space) :=
            hu.eventually ((isOpen_compl_inl_of_mem O hOc).mem_nhds (by simp))
          obtain ⟨N, hN⟩ := eventually_atTop.1 hevO
          have hge : N ≤ (build (2 * N + 1)).1 := le_trans (by omega) (hbuild_k_ge (2 * N + 1))
          exact hN _ hge ⟨(build (2 * N + 1)).2.1, ⟨N, rfl⟩, (hbuild_u (2 * N + 1)).symm⟩
        · have hEc : Eᶜ ∈ ultrafilter := Ultrafilter.compl_mem_iff_notMem.2 hE
          have hevE : ∀ᶠ k in atTop, u k ∈ ((Sum.inl '' E)ᶜ : Set Space) :=
            hu.eventually ((isOpen_compl_inl_of_mem E hEc).mem_nhds (by simp))
          obtain ⟨N, hN⟩ := eventually_atTop.1 hevE
          have hge : N ≤ (build (2 * N)).1 := le_trans (by omega) (hbuild_k_ge (2 * N))
          exact hN _ hge ⟨(build (2 * N)).2.1, ⟨N, rfl⟩, (hbuild_u (2 * N)).symm⟩
    filter_upwards [hev₁, hev₂] with k hk1 hk2
    cases h : u k with
    | inl n => exact absurd ⟨n, h.symm⟩ hk2
    | inr y =>
      by_contra hne
      have hyr : y ≠ r := fun hy ↦ hne (congrArg Sum.inr hy)
      exact hk1 ⟨y, ⟨⟨k, h⟩, hyr⟩, h.symm⟩

/-- The ultrafilter–cocountable topology on `ℕ ⊕ ℝ` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace :
    ¬ @CountableDenseHomogeneousSpace Space topology := by
  intro hCDH
  let D₁ : Set Space := range Sum.inl
  let D₂ : Set Space := insert (Sum.inr 0) D₁
  have hD₁_cnt : D₁.Countable := countable_range _
  have hD₁_dense : Dense D₁ := by
    intro x
    rw [mem_closure_iff]
    intro U hU hxU
    rcases hU with hU | ⟨_, hUp⟩
    · cases x with
      | inl n => exact ⟨Sum.inl n, hxU, n, rfl⟩
      | inr r =>
        have : r ∈ Sum.inr ⁻¹' U := hxU
        rw [hU] at this
        exact False.elim this
    · obtain ⟨n, hn⟩ := ultrafilter.nonempty_of_mem hUp
      exact ⟨Sum.inl n, hn, n, rfl⟩
  have hD₂_cnt : D₂.Countable := hD₁_cnt.insert _
  have hD₂_dense : Dense D₂ := hD₁_dense.mono (subset_insert _ _)
  obtain ⟨h, hh⟩ := hCDH.out D₁ D₂ hD₁_cnt hD₁_dense hD₂_cnt hD₂_dense
  have hp_mem : Sum.inr 0 ∈ h '' D₁ := hh.symm ▸ mem_insert _ _
  obtain ⟨q, ⟨n, rfl⟩, hqp⟩ := hp_mem
  have hp_iso : IsOpen ({Sum.inr 0} : Set Space) := by
    have himg : h '' {Sum.inl n} = {Sum.inr 0} := by rw [image_singleton, hqp]
    rw [← himg]
    exact h.isOpenMap {Sum.inl n} (isOpen_singleton_inl n)
  obtain ⟨z, hz_eq, m, hm⟩ := (mem_closure_iff.1 (hD₁_dense (Sum.inr 0))) {Sum.inr 0} hp_iso rfl
  rw [mem_singleton_iff] at hz_eq
  exact Sum.inl_ne_inr (hm.trans hz_eq)

/-- The ultrafilter–cocountable topology on `ℕ ⊕ ℝ` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬ @HasCountableDispersionSet Space topology := by
  rintro ⟨D, hDcnt, hDtd⟩
  let A : Set ℝ := (Sum.inr ⁻¹' D)ᶜ
  have hAc_cnt : Aᶜ.Countable := by
    rw [compl_compl]
    exact hDcnt.preimage Sum.inr_injective
  let S : Set Space := Sum.inr '' A
  have hS_sub : S ⊆ Dᶜ := by
    rintro _ ⟨r, hr, rfl⟩ hrD
    exact hr hrD
  have hS_preconn : IsPreconnected S := by
    intro U V hU hV hSUV ⟨_, ⟨r₁, hr₁, rfl⟩, hU₁⟩ ⟨_, ⟨r₂, hr₂, rfl⟩, hV₂⟩
    have hUc : (Sum.inr ⁻¹' U)ᶜ.Countable := by
      rcases hU with hU | ⟨hUc, _⟩
      · have : r₁ ∈ Sum.inr ⁻¹' U := hU₁; rw [hU] at this; exact False.elim this
      · exact hUc
    have hVc : (Sum.inr ⁻¹' V)ᶜ.Countable := by
      rcases hV with hV | ⟨hVc, _⟩
      · have : r₂ ∈ Sum.inr ⁻¹' V := hV₂; rw [hV] at this; exact False.elim this
      · exact hVc
    have hbad_cnt : (Aᶜ ∪ (Sum.inr ⁻¹' U)ᶜ ∪ (Sum.inr ⁻¹' V)ᶜ).Countable :=
      (hAc_cnt.union hUc).union hVc
    have hnot_univ : (Aᶜ ∪ (Sum.inr ⁻¹' U)ᶜ ∪ (Sum.inr ⁻¹' V)ᶜ) ≠ univ := fun h ↦
      Cardinal.not_countable_real (h ▸ hbad_cnt)
    obtain ⟨r, hr⟩ : ∃ r : ℝ, r ∉ Aᶜ ∪ (Sum.inr ⁻¹' U)ᶜ ∪ (Sum.inr ⁻¹' V)ᶜ := by
      by_contra h
      push Not at h
      exact hnot_univ (eq_univ_of_forall h)
    simp only [mem_union, mem_compl_iff, not_or, not_not] at hr
    exact ⟨Sum.inr r, ⟨r, hr.1.1, rfl⟩, hr.1.2, hr.2⟩
  have hsub := hDtd S hS_sub hS_preconn
  have hA_not_sub : ¬ A.Subsingleton := by
    intro hAs
    have hR : (univ : Set ℝ).Countable := by
      rw [show (univ : Set ℝ) = A ∪ Aᶜ from (union_compl_self A).symm]
      exact hAs.countable.union hAc_cnt
    exact Cardinal.not_countable_real hR
  rw [Set.not_subsingleton_iff] at hA_not_sub
  obtain ⟨r₁, hr₁, r₂, hr₂, hne⟩ := hA_not_sub
  exact hne (Sum.inr_injective (hsub ⟨r₁, hr₁, rfl⟩ ⟨r₂, hr₂, rfl⟩))

end TopologyByExample.UltrafilterCocountableSum
