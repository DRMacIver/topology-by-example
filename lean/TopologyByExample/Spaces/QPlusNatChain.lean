/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import TopologyByExample.Theorems.CompletelyNormalHyperconnected
public import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# Completely normal ultraconnected non-weakly-locally-compact space

Fix an injection `idxQ : ℚ → ℕ` and form the disjoint union `Space = ℚ ⊔ ℕ`.
A subset `U ⊆ Space` is open if and only if:
* `Space.q ⁻¹' U` is open in the usual topology on `ℚ`, and
* whenever `Space.n k ∈ U`, both `{m | m < k} ⊆ Space.n ⁻¹' U` and
  `{r : ℚ | idxQ r ≤ k} ⊆ Space.q ⁻¹' U`.

In ZFC this space is:
* **ultraconnected** (hence strongly connected): every nonempty closed set contains a tail
  `{Space.n m | N ≤ m}`;
* **completely normal**: any two nonempty separated sets cannot both meet the `ℕ` chain, and if
  one meets the `ℕ` chain it meets it in a bounded set with maximum `M`, so adding the finite set
  `{r : ℚ | idxQ r ≤ M}` preserves separation in the completely normal space `ℚ`;
* **not weakly locally compact**: any compact neighbourhood `K` of `Space.q 0` meets the `ℕ` chain
  in a bounded set `≤ M`, leaving an irrational `r` near `0` outside `{q : ℚ | idxQ q ≤ M}` around
  which increasing exteriors cover `K` with no finite subcover.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.QPlusNatChain

/-- Fixed injection `ℚ → ℕ`. -/
def idxQ : ℚ → ℕ := (Countable.exists_injective_nat ℚ).choose

theorem idxQ_injective : Function.Injective idxQ :=
  (Countable.exists_injective_nat ℚ).choose_spec

/-- Underlying set `ℚ ⊔ ℕ`. -/
inductive Space : Type
  | q (x : ℚ)
  | n (k : ℕ)

private theorem q_injective : Function.Injective Space.q := fun _ _ h ↦ by cases h; rfl
private theorem n_injective : Function.Injective Space.n := fun _ _ h ↦ by cases h; rfl

/-- Topology on `Space`. -/
instance instTopologicalSpace : TopologicalSpace Space where
  IsOpen U :=
    IsOpen (Space.q ⁻¹' U) ∧
    ∀ k : ℕ, Space.n k ∈ U →
      (∀ m < k, Space.n m ∈ U) ∧
      (∀ r : ℚ, idxQ r ≤ k → Space.q r ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨fun _ _ ↦ mem_univ _, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ :=
    ⟨h₁.1.inter h₂.1, fun k hk ↦
      ⟨fun m hm ↦ ⟨(h₁.2 k hk.1).1 m hm, (h₂.2 k hk.2).1 m hm⟩,
       fun r hr ↦ ⟨(h₁.2 k hk.1).2 r hr, (h₂.2 k hk.2).2 r hr⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1, fun k hk ↦ ?_⟩
    obtain ⟨U, hUS, hkU⟩ := hk
    exact ⟨fun m hm ↦ ⟨U, hUS, (hS U hUS).2 k hkU |>.1 m hm⟩,
      fun r hr ↦ ⟨U, hUS, (hS U hUS).2 k hkU |>.2 r hr⟩⟩

/-- `Space` is nonempty. -/
instance instNonempty : Nonempty Space := ⟨Space.q 0⟩

private theorem isOpen_q_image {U : Set ℚ} (hUo : IsOpen U) : IsOpen (Space.q '' U) := by
  refine ⟨by rw [preimage_image_eq U q_injective]; exact hUo, fun _ h ↦ ?_⟩
  rcases h with ⟨_, _, h⟩; cases h

private theorem isOpen_union_Iic {U : Set ℚ} (hUo : IsOpen U) (M : ℕ)
    (hF : ∀ r : ℚ, idxQ r ≤ M → r ∈ U) : IsOpen (Space.q '' U ∪ Space.n '' Iic M) := by
  refine ⟨?_, fun k hk ↦ ?_⟩
  · have heq : Space.q ⁻¹' (Space.q '' U ∪ Space.n '' Iic M) = U := by ext x; simp
    rw [heq]; exact hUo
  · have hkM : k ≤ M := by
      rcases hk with ⟨_, _, h⟩ | ⟨m, hm, h⟩
      · cases h
      · exact n_injective h ▸ hm
    exact ⟨fun m hm ↦ Or.inr ⟨m, hm.le.trans hkM, rfl⟩,
      fun r hr ↦ Or.inl ⟨r, hF r (hr.trans hkM), rfl⟩⟩

private theorem continuous_q : Continuous Space.q :=
  continuous_def.mpr fun _ hU ↦ hU.1

private theorem tail_subset_closure_singleton (x : Space) :
    ∃ N : ℕ, ∀ m ≥ N, Space.n m ∈ closure ({x} : Set Space) := by
  cases x with
  | q r =>
    refine ⟨idxQ r, fun m hm ↦ mem_closure_iff.mpr fun U hUo hmU ↦ ?_⟩
    exact ⟨Space.q r, (hUo.2 m hmU).2 r hm, rfl⟩
  | n k =>
    refine ⟨k, fun m hm ↦ mem_closure_iff.mpr fun U hUo hmU ↦ ?_⟩
    rcases lt_or_eq_of_le hm with hlt | rfl
    · exact ⟨Space.n k, (hUo.2 m hmU).1 k hlt, rfl⟩
    · exact ⟨Space.n k, hmU, rfl⟩

/-- `Space` is ultraconnected (hence strongly connected). -/
theorem ultraconnectedSpace : UltraconnectedSpace Space := by
  refine ⟨fun x₁ x₂ ↦ ?_⟩
  obtain ⟨N₁, hN₁⟩ := tail_subset_closure_singleton x₁
  obtain ⟨N₂, hN₂⟩ := tail_subset_closure_singleton x₂
  exact ⟨Space.n (max N₁ N₂), hN₁ _ (le_max_left _ _), hN₂ _ (le_max_right _ _)⟩

private theorem rat_separate {A₀ B₀ : Set ℚ}
    (h1 : Disjoint (closure A₀) B₀) (h2 : Disjoint A₀ (closure B₀)) :
    ∃ U₀ V₀ : Set ℚ, IsOpen U₀ ∧ IsOpen V₀ ∧ A₀ ⊆ U₀ ∧ B₀ ⊆ V₀ ∧ Disjoint U₀ V₀ := by
  have hdisj : Disjoint (𝓝ˢ A₀) (𝓝ˢ B₀) := CompletelyNormalSpace.completely_normal h1 h2
  obtain ⟨S, hS, T, hT, hST⟩ := Filter.disjoint_iff.mp hdisj
  obtain ⟨U₀, hU₀o, hAU₀, hU₀S⟩ := mem_nhdsSet_iff_exists.mp hS
  obtain ⟨V₀, hV₀o, hBV₀, hV₀T⟩ := mem_nhdsSet_iff_exists.mp hT
  exact ⟨U₀, V₀, hU₀o, hV₀o, hAU₀, hBV₀, hST.mono hU₀S hV₀T⟩

private theorem sep_of_nat_left {A B : Set Space}
    (hAB : Disjoint (closure A) B) (hBA : Disjoint A (closure B))
    (hAN : (Space.n ⁻¹' A).Nonempty) (hBN : Space.n ⁻¹' B = ∅) :
    ∃ U V : Set Space, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
  by_cases hBe : B = ∅
  · subst hBe
    exact ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, Subset.rfl, disjoint_empty _⟩
  · obtain ⟨y, hyB⟩ := Set.ne_empty_iff_nonempty.mp hBe
    obtain ⟨qB, rfl⟩ : ∃ r : ℚ, y = Space.q r := by
      cases y with
      | q r => exact ⟨r, rfl⟩
      | n k => exact ((eq_empty_iff_forall_notMem.mp hBN) k hyB).elim
    have hAbdd : ∀ k : ℕ, Space.n k ∈ A → k < idxQ qB := by
      intro k hkA
      by_contra hge
      have hle : idxQ qB ≤ k := le_of_not_gt hge
      have hcl : Space.n k ∈ closure ({Space.q qB} : Set Space) :=
        mem_closure_iff.mpr fun U hUo hkU ↦ ⟨Space.q qB, (hUo.2 k hkU).2 qB hle, rfl⟩
      exact disjoint_left.mp hBA hkA (closure_mono (singleton_subset_iff.mpr hyB) hcl)
    have hAfin : (Space.n ⁻¹' A).Finite :=
      (finite_lt_nat (idxQ qB)).subset fun k hk ↦ hAbdd k hk
    let s : Finset ℕ := hAfin.toFinset
    have hsne : s.Nonempty := by
      obtain ⟨k, hk⟩ := hAN
      exact ⟨k, hAfin.mem_toFinset.mpr hk⟩
    let M : ℕ := s.max' hsne
    have hMA : Space.n M ∈ A := hAfin.mem_toFinset.mp (Finset.max'_mem s hsne)
    have hMmax : ∀ k, Space.n k ∈ A → k ≤ M := fun k hk ↦
      Finset.le_max' s k (hAfin.mem_toFinset.mpr hk)
    have hMnotClB : Space.n M ∉ closure B := fun h ↦ disjoint_left.mp hBA hMA h
    obtain ⟨W, hWo, hMW, hWdisj⟩ : ∃ W, IsOpen W ∧ Space.n M ∈ W ∧ Disjoint W B := by
      rw [mem_closure_iff] at hMnotClB
      push Not at hMnotClB
      obtain ⟨W, hWo, hMW, hWB⟩ := hMnotClB
      exact ⟨W, hWo, hMW, Set.disjoint_iff_inter_eq_empty.mpr hWB⟩
    let F : Set ℚ := {r : ℚ | idxQ r ≤ M}
    have hFfin : F.Finite := (finite_le_nat M).preimage idxQ_injective.injOn
    have hFsubW : F ⊆ Space.q ⁻¹' W := fun r hr ↦ (hWo.2 M hMW).2 r hr
    let A₀ : Set ℚ := (Space.q ⁻¹' A) ∪ F
    let B₀ : Set ℚ := Space.q ⁻¹' B
    have hcl_pre : ∀ S : Set Space, closure (Space.q ⁻¹' S) ⊆ Space.q ⁻¹' closure S := fun S ↦
      continuous_q.closure_preimage_subset S
    have hsep1 : Disjoint (closure A₀) B₀ := by
      rw [closure_union, hFfin.isClosed.closure_eq, disjoint_union_left]
      refine ⟨?_, ?_⟩
      · rw [disjoint_left]
        intro r hrA hrB
        exact disjoint_left.mp hAB (hcl_pre A hrA) hrB
      · rw [disjoint_left]
        intro r hrF hrB
        exact disjoint_left.mp hWdisj (hFsubW hrF) hrB
    have hsep2 : Disjoint A₀ (closure B₀) := by
      rw [disjoint_union_left]
      refine ⟨?_, ?_⟩
      · rw [disjoint_left]
        intro r hrA hrB
        exact disjoint_left.mp hBA hrA (hcl_pre B hrB)
      · rw [disjoint_left]
        intro r hrF hrB
        obtain ⟨r', hr'W, hr'B⟩ := mem_closure_iff.mp hrB _ hWo.1 (hFsubW hrF)
        exact disjoint_left.mp hWdisj hr'W hr'B
    obtain ⟨U₀, V₀, hU₀o, hV₀o, hAU₀, hBV₀, hUVdisj⟩ := rat_separate hsep1 hsep2
    refine ⟨Space.q '' U₀ ∪ Space.n '' Iic M, Space.q '' V₀,
      isOpen_union_Iic hU₀o M fun r hr ↦ hAU₀ (Or.inr hr),
      isOpen_q_image hV₀o, ?_, ?_, ?_⟩
    · intro x hxA
      cases x with
      | q r => exact Or.inl ⟨r, hAU₀ (Or.inl hxA), rfl⟩
      | n k => exact Or.inr ⟨k, hMmax k hxA, rfl⟩
    · intro x hxB
      cases x with
      | q r => exact ⟨r, hBV₀ hxB, rfl⟩
      | n k => exact ((eq_empty_iff_forall_notMem.mp hBN) k hxB).elim
    · rw [disjoint_left]
      rintro x (⟨r₁, hr₁, rfl⟩ | ⟨_, _, rfl⟩) ⟨r₂, hr₂, hEq⟩
      · exact disjoint_left.mp hUVdisj hr₁ (q_injective hEq ▸ hr₂)
      · cases hEq

/-- `Space` is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace Space := by
  refine ⟨fun {A B} hAB hBA ↦ ?_⟩
  have toDisj : ∀ U V : Set Space, IsOpen U → IsOpen V → A ⊆ U → B ⊆ V → Disjoint U V →
      Disjoint (𝓝ˢ A) (𝓝ˢ B) := fun U V hUo hVo hAU hBV hdisj ↦
    Filter.disjoint_iff.mpr ⟨U, hUo.mem_nhdsSet.mpr hAU, V, hVo.mem_nhdsSet.mpr hBV, hdisj⟩
  by_cases hAN : (Space.n ⁻¹' A).Nonempty
  · by_cases hBN : (Space.n ⁻¹' B).Nonempty
    · obtain ⟨a, ha⟩ := hAN
      obtain ⟨b, hb⟩ := hBN
      rcases le_total a b with hab | hba
      · have hcl : Space.n b ∈ closure A := by
          refine closure_mono (singleton_subset_iff.mpr (show Space.n a ∈ A from ha)) ?_
          refine mem_closure_iff.mpr fun U hUo hbU ↦ ?_
          rcases lt_or_eq_of_le hab with hlt | rfl
          · exact ⟨Space.n a, (hUo.2 b hbU).1 a hlt, rfl⟩
          · exact ⟨Space.n a, hbU, rfl⟩
        exact (disjoint_left.mp hAB hcl hb).elim
      · have hcl : Space.n a ∈ closure B := by
          refine closure_mono (singleton_subset_iff.mpr (show Space.n b ∈ B from hb)) ?_
          refine mem_closure_iff.mpr fun U hUo haU ↦ ?_
          rcases lt_or_eq_of_le hba with hlt | rfl
          · exact ⟨Space.n b, (hUo.2 a haU).1 b hlt, rfl⟩
          · exact ⟨Space.n b, haU, rfl⟩
        exact (disjoint_left.mp hBA ha hcl).elim
    · obtain ⟨U, V, hUo, hVo, hAU, hBV, hdisj⟩ :=
        sep_of_nat_left hAB hBA hAN (Set.not_nonempty_iff_eq_empty.mp hBN)
      exact toDisj U V hUo hVo hAU hBV hdisj
  · by_cases hBN : (Space.n ⁻¹' B).Nonempty
    · obtain ⟨V, U, hVo, hUo, hBV, hAU, hdisj⟩ :=
        sep_of_nat_left hBA.symm hAB.symm hBN (Set.not_nonempty_iff_eq_empty.mp hAN)
      exact toDisj U V hUo hVo hAU hBV hdisj.symm
    · have hAe : Space.n ⁻¹' A = ∅ := Set.not_nonempty_iff_eq_empty.mp hAN
      have hBe : Space.n ⁻¹' B = ∅ := Set.not_nonempty_iff_eq_empty.mp hBN
      have hcl_pre : ∀ S : Set Space, closure (Space.q ⁻¹' S) ⊆ Space.q ⁻¹' closure S := fun S ↦
        continuous_q.closure_preimage_subset S
      have hsep1 : Disjoint (closure (Space.q ⁻¹' A)) (Space.q ⁻¹' B) := by
        rw [disjoint_left]
        intro r hrA hrB
        exact disjoint_left.mp hAB (hcl_pre A hrA) hrB
      have hsep2 : Disjoint (Space.q ⁻¹' A) (closure (Space.q ⁻¹' B)) := by
        rw [disjoint_left]
        intro r hrA hrB
        exact disjoint_left.mp hBA hrA (hcl_pre B hrB)
      obtain ⟨U₀, V₀, hU₀o, hV₀o, hAU₀, hBV₀, hdisj⟩ := rat_separate hsep1 hsep2
      refine toDisj (Space.q '' U₀) (Space.q '' V₀)
        (isOpen_q_image hU₀o) (isOpen_q_image hV₀o) ?_ ?_ ?_
      · intro x hx
        cases x with
        | q r => exact ⟨r, hAU₀ hx, rfl⟩
        | n k => exact ((eq_empty_iff_forall_notMem.mp hAe) k hx).elim
      · intro x hx
        cases x with
        | q r => exact ⟨r, hBV₀ hx, rfl⟩
        | n k => exact ((eq_empty_iff_forall_notMem.mp hBe) k hx).elim
      · rw [disjoint_left]
        rintro _ ⟨r₁, hr₁, rfl⟩ ⟨r₂, hr₂, hEq⟩
        exact disjoint_left.mp hdisj hr₁ (q_injective hEq ▸ hr₂)

/-- `Space` is not weakly locally compact: `Space.q 0` has no compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace Space := by
  intro hwlc
  obtain ⟨K, hKcomp, hKnhds⟩ := hwlc.exists_compact_mem_nhds (Space.q 0)
  obtain ⟨U, hUK, hUo, h0U⟩ := mem_nhds_iff.mp hKnhds
  have hKnatBdd : ∃ M : ℕ, ∀ k : ℕ, Space.n k ∈ K → k ≤ M := by
    let cov : ℕ → Set Space := fun m ↦ Space.q '' univ ∪ Space.n '' Iic m
    have hcovO : ∀ m, IsOpen (cov m) := fun m ↦
      isOpen_union_Iic isOpen_univ m fun _ _ ↦ mem_univ _
    have hcovU : K ⊆ ⋃ m, cov m := fun x _ ↦ by
      cases x with
      | q r => exact mem_iUnion.mpr ⟨0, Or.inl ⟨r, trivial, rfl⟩⟩
      | n k => exact mem_iUnion.mpr ⟨k, Or.inr ⟨k, mem_Iic.mpr le_rfl, rfl⟩⟩
    obtain ⟨s, hs⟩ := hKcomp.elim_finite_subcover cov hcovO hcovU
    refine ⟨s.sup id, fun k hkK ↦ ?_⟩
    obtain ⟨m, hms, hkm⟩ := mem_iUnion₂.mp (hs hkK)
    rcases hkm with ⟨_, _, h⟩ | ⟨j, hjm, h⟩
    · cases h
    · exact (n_injective h ▸ hjm).trans (Finset.le_sup (f := id) hms)
  obtain ⟨M, hM⟩ := hKnatBdd
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.mp hUo.1 0 h0U
  obtain ⟨a, ha0, haε⟩ := exists_rat_btwn (half_pos hεpos)
  let r : ℝ := (a : ℝ) * Real.sqrt 2
  have hr_irr : Irrational r := by
    have ha_ne : (a : ℚ) ≠ 0 := by
      have : (0 : ℝ) < (a : ℝ) := ha0
      exact_mod_cast this.ne'
    exact irrational_sqrt_two.ratCast_mul ha_ne
  have hr_pos : 0 < r := mul_pos ha0 (Real.sqrt_pos.mpr (by norm_num))
  have hr_lt : r < ε := by
    have hsq : Real.sqrt 2 < 2 := by
      rw [Real.sqrt_lt' (by norm_num)]
      norm_num
    calc r = (a : ℝ) * Real.sqrt 2 := rfl
      _ < (a : ℝ) * 2 := mul_lt_mul_of_pos_left hsq ha0
      _ < (ε / 2) * 2 := mul_lt_mul_of_pos_right haε (by norm_num)
      _ = ε := by ring
  let Fset : Set ℚ := {q : ℚ | idxQ q ≤ M}
  have hFfin : Fset.Finite := (finite_le_nat M).preimage idxQ_injective.injOn
  have hdist_pos : ∃ δ : ℝ, 0 < δ ∧ ∀ q : ℚ, idxQ q ≤ M → δ < |(q : ℝ) - r| := by
    by_cases hFne : hFfin.toFinset.Nonempty
    · have hne : ∀ q ∈ hFfin.toFinset, (0 : ℝ) < |(q : ℝ) - r| := fun q _ ↦
        abs_pos.mpr (sub_ne_zero.mpr (hr_irr.ne_rat q).symm)
      let δ₀ : ℝ := hFfin.toFinset.inf' hFne fun q ↦ |(q : ℝ) - r|
      have hδ₀ : 0 < δ₀ := (Finset.lt_inf'_iff _).mpr hne
      refine ⟨δ₀ / 2, half_pos hδ₀, fun q hq ↦ ?_⟩
      have hle : δ₀ ≤ |(q : ℝ) - r| := Finset.inf'_le _ (hFfin.mem_toFinset.mpr hq)
      linarith
    · refine ⟨1, zero_lt_one, fun q hq ↦ ?_⟩
      exact (hFne ⟨q, hFfin.mem_toFinset.mpr hq⟩).elim
  obtain ⟨δ, hδpos, hδF⟩ := hdist_pos
  have hcast : Continuous (fun q : ℚ ↦ (q : ℝ)) :=
    Metric.continuous_iff.mpr fun x e he ↦ ⟨e, he, fun y hy ↦ by
      simpa [Real.dist_eq, Rat.dist_eq] using hy⟩
  let Wq : ℕ → Set ℚ := fun m ↦ {q : ℚ | δ / ((m : ℝ) + 1) < |(q : ℝ) - r|}
  have hWqo : ∀ m, IsOpen (Wq m) := fun m ↦
    isOpen_lt continuous_const (continuous_abs.comp (hcast.sub continuous_const))
  let W : ℕ → Set Space := fun m ↦ Space.q '' Wq m ∪ Space.n '' Iic M
  have hWo : ∀ m, IsOpen (W m) := fun m ↦
    isOpen_union_Iic (hWqo m) M fun q hq ↦ by
      have hdiv : δ / ((m : ℝ) + 1) ≤ δ :=
        div_le_self hδpos.le (by linarith [m.cast_nonneg (α := ℝ)])
      exact lt_of_le_of_lt hdiv (hδF q hq)
  have hWcov : K ⊆ ⋃ m, W m := fun x hxK ↦ by
    cases x with
    | q q₀ =>
      have hpos : 0 < |(q₀ : ℝ) - r| := abs_pos.mpr (sub_ne_zero.mpr (hr_irr.ne_rat q₀).symm)
      obtain ⟨m, hm⟩ := exists_nat_gt (δ / |(q₀ : ℝ) - r|)
      refine mem_iUnion.mpr ⟨m, Or.inl ⟨q₀, ?_, rfl⟩⟩
      change δ / ((m : ℝ) + 1) < |(q₀ : ℝ) - r|
      rw [div_lt_iff₀ (by positivity)]
      have h1 : δ < |(q₀ : ℝ) - r| * (m : ℝ) := by
        rw [div_lt_iff₀ hpos] at hm; linarith
      nlinarith
    | n k =>
      exact mem_iUnion.mpr ⟨0, Or.inr ⟨k, hM k hxK, rfl⟩⟩
  obtain ⟨s, hs⟩ := hKcomp.elim_finite_subcover W hWo hWcov
  let N : ℕ := s.sup id
  let rad : ℝ := min (min r (ε - r)) (δ / ((N : ℝ) + 1))
  have hrad : 0 < rad := lt_min (lt_min hr_pos (sub_pos.mpr hr_lt)) (by positivity)
  obtain ⟨q₀, hqlo, hqhi⟩ := exists_rat_btwn (show r < r + rad by linarith)
  have hqU : q₀ ∈ Space.q ⁻¹' U := by
    apply hεsub
    rw [Metric.mem_ball, Rat.dist_eq]
    have hq_pos : (0 : ℝ) < (q₀ : ℝ) := lt_trans hr_pos hqlo
    have hq_lt : (q₀ : ℝ) < ε := by
      have : rad ≤ ε - r := (min_le_left _ _).trans (min_le_right _ _)
      linarith
    simp only [Rat.cast_zero, sub_zero, abs_of_pos hq_pos]
    exact hq_lt
  have hqK : Space.q q₀ ∈ K := hUK hqU
  obtain ⟨m, hms, hqm⟩ := mem_iUnion₂.mp (hs hqK)
  rcases hqm with ⟨q', hq'W, hEq⟩ | ⟨_, _, hEq⟩
  · have hqq : q' = q₀ := q_injective hEq
    rw [hqq] at hq'W
    have hmN : m ≤ N := Finset.le_sup (f := id) hms
    have hdiv : δ / ((N : ℝ) + 1) ≤ δ / ((m : ℝ) + 1) :=
      div_le_div_of_nonneg_left hδpos.le (by positivity)
        (by exact_mod_cast Nat.add_le_add_right hmN 1)
    have hrad_le : rad ≤ δ / ((N : ℝ) + 1) := min_le_right _ _
    have habs : |(q₀ : ℝ) - r| < rad := by
      rw [abs_of_pos (sub_pos.mpr hqlo)]
      linarith
    have hlt : δ / ((m : ℝ) + 1) < |(q₀ : ℝ) - r| := hq'W
    linarith
  · cases hEq

end TopologyByExample.QPlusNatChain
