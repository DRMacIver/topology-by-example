/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.BaireBranchFamily
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Bounded finitely additive set functions and `C(βℕ)`

This file contains the combinatorial core of the classical theorem of Phillips (1940) that `c₀`
is not complemented in `ℓ_∞`, in the form of Whitley's proof (1966) by an uncountable almost
disjoint family.

* `TopologyByExample.Phillips.IsFinMeasure.countable_ne_zero`: a bounded real function on the
  subsets of `ℕ` that is additive on disjoint sets and vanishes on singletons is nonzero on only
  countably many members of an almost disjoint family.
* `TopologyByExample.Phillips.not_exists_biorthogonal`: there are no functions `u k ∈ C(βℕ)` and
  functionals `lam n` on `C(βℕ)`, uniformly bounded and tending to `0` pointwise, with
  `lam n (u k) = δ_{kn}`, such that the `u k` are point-finite on `ℕ` and have uniformly bounded
  finite sums on `ℕ`.

The almost disjoint family used is the family of branches of `TopologyByExample.BaireBranches`.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.Phillips

open Set Filter Topology
open TopologyByExample.BaireBranches

/-- A real function on the subsets of `ℕ` that is bounded by `M`, additive on disjoint sets and
zero on singletons. -/
structure IsFinMeasure (Θ : Set ℕ → ℝ) (M : ℝ) : Prop where
  /-- The function is bounded by `M`. -/
  bound : ∀ A, |Θ A| ≤ M
  /-- The function is additive on disjoint sets. -/
  add : ∀ A B, Disjoint A B → Θ (A ∪ B) = Θ A + Θ B
  /-- The function vanishes on singletons. -/
  single : ∀ k, Θ {k} = 0

namespace IsFinMeasure

variable {Θ : Set ℕ → ℝ} {M : ℝ}

/-- The negative of such a function is of the same kind. -/
theorem neg (h : IsFinMeasure Θ M) : IsFinMeasure (fun A => -Θ A) M where
  bound A := by simpa using h.bound A
  add A B hAB := by rw [h.add A B hAB]; ring
  single k := by simp [h.single k]

/-- The function vanishes on the empty set. -/
theorem empty (h : IsFinMeasure Θ M) : Θ ∅ = 0 := by
  have := h.add ∅ ∅ (disjoint_empty _)
  rw [union_empty] at this
  linarith

/-- The function vanishes on finite sets. -/
theorem finite (h : IsFinMeasure Θ M) {F : Set ℕ} (hF : F.Finite) : Θ F = 0 := by
  induction F, hF using Set.Finite.induction_on with
  | empty => exact h.empty
  | @insert a s ha _ ih =>
    rw [insert_eq, h.add _ _ (disjoint_singleton_left.2 ha), h.single, ih, add_zero]

/-- The function is additive on almost disjoint sets. -/
theorem union_of_finite_inter (h : IsFinMeasure Θ M) {A B : Set ℕ} (hAB : (A ∩ B).Finite) :
    Θ (A ∪ B) = Θ A + Θ B := by
  have h1 : Θ (A ∪ B) = Θ A + Θ (B \ A) := by
    rw [← union_sdiff_self, h.add _ _ disjoint_sdiff_right]
  have h2 : Θ B = Θ (B \ A) + Θ (A ∩ B) := by
    rw [← h.add _ _ (disjoint_sdiff_left.mono_right inter_subset_left), inter_comm,
      sdiff_union_inter]
  rw [h1, h2, h.finite hAB, add_zero]

/-- The function is additive on finite subfamilies of an almost disjoint family. -/
theorem biUnion (h : IsFinMeasure Θ M) {ι : Type*} {A : ι → Set ℕ}
    (hA : ∀ i j, i ≠ j → (A i ∩ A j).Finite) (S : Finset ι) :
    Θ (⋃ i ∈ S, A i) = ∑ i ∈ S, Θ (A i) := by
  classical
  induction S using Finset.induction_on with
  | empty => simpa using h.empty
  | insert a S ha ih =>
    rw [Finset.set_biUnion_insert, Finset.sum_insert ha, ← ih]
    refine h.union_of_finite_inter ?_
    rw [inter_iUnion₂]
    exact S.finite_toSet.biUnion fun i hi => hA a i fun hai => ha (hai ▸ hi)

/-- Only finitely many members of an almost disjoint family have value at least `ε > 0`. -/
theorem finite_le (h : IsFinMeasure Θ M) {ι : Type*} {A : ι → Set ℕ}
    (hA : ∀ i j, i ≠ j → (A i ∩ A j).Finite) {ε : ℝ} (hε : 0 < ε) :
    {i | ε ≤ Θ (A i)}.Finite := by
  by_contra hinf
  obtain ⟨n, hn⟩ := exists_nat_gt (M / ε)
  obtain ⟨t, ht, htn⟩ := Set.Infinite.exists_subset_card_eq hinf n
  have h1 : (n : ℝ) * ε ≤ ∑ i ∈ t, Θ (A i) := by
    have := Finset.card_nsmul_le_sum t (fun i => Θ (A i)) ε fun i hi => ht hi
    rwa [htn, nsmul_eq_mul] at this
  have h2 : ∑ i ∈ t, Θ (A i) ≤ M := by
    rw [← h.biUnion hA t]
    exact (le_abs_self _).trans (h.bound _)
  have h3 : M < n * ε := (div_lt_iff₀ hε).1 hn
  linarith

/-- The function is nonzero on only countably many members of an almost disjoint family. -/
theorem countable_ne_zero (h : IsFinMeasure Θ M) {ι : Type*} {A : ι → Set ℕ}
    (hA : ∀ i j, i ≠ j → (A i ∩ A j).Finite) : {i | Θ (A i) ≠ 0}.Countable := by
  have hsub : {i | Θ (A i) ≠ 0} ⊆
      ⋃ j : ℕ, ({i | 1 / ((j : ℝ) + 1) ≤ Θ (A i)} ∪ {i | 1 / ((j : ℝ) + 1) ≤ -Θ (A i)}) := by
    intro i hi
    rcases lt_or_gt_of_ne (show Θ (A i) ≠ 0 from hi) with hneg | hpos
    · obtain ⟨j, hj⟩ := exists_nat_one_div_lt (neg_pos.2 hneg)
      exact mem_iUnion.2 ⟨j, Or.inr hj.le⟩
    · obtain ⟨j, hj⟩ := exists_nat_one_div_lt hpos
      exact mem_iUnion.2 ⟨j, Or.inl hj.le⟩
  refine Countable.mono hsub (countable_iUnion fun j => ?_)
  have hj : (0 : ℝ) < 1 / ((j : ℝ) + 1) := Nat.one_div_pos_of_nat
  exact ((h.finite_le hA hj).union (h.neg.finite_le hA hj)).countable

end IsFinMeasure

/-- The space of sequences of natural numbers is uncountable. -/
theorem uncountable_nat_fun : Uncountable (ℕ → ℕ) := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  simpa using Cardinal.aleph0_lt_continuum

/-- A bounded real function on `ℕ` extends to a continuous function on `βℕ` with the same
bound. -/
theorem exists_extension_of_bounded (b : ℕ → ℝ) (C : ℝ) (hb : ∀ m, |b m| ≤ C) :
    ∃ G : C(Ultrafilter ℕ, ℝ), (∀ m, G (pure m) = b m) ∧ ‖G‖ ≤ C := by
  have hC : 0 ≤ C := (abs_nonneg _).trans (hb 0)
  let b' : ℕ → Icc (-C) C := fun m => ⟨b m, abs_le.1 (hb m)⟩
  refine ⟨⟨fun p => ((Ultrafilter.extend b' p : Icc (-C) C) : ℝ),
    continuous_subtypeVal.comp (continuous_ultrafilter_extend b')⟩, fun m => ?_, ?_⟩
  · exact congrArg Subtype.val (congrFun (ultrafilter_extend_extends b') m)
  · refine (ContinuousMap.norm_le _ hC).2 fun p => ?_
    exact abs_le.2 (Ultrafilter.extend b' p).property

/-- Continuous functions on `βℕ` that agree on `ℕ` are equal. -/
theorem ext_of_pure {G G' : C(Ultrafilter ℕ, ℝ)} (h : ∀ m : ℕ, G (pure m) = G' (pure m)) :
    G = G' := by
  refine DFunLike.coe_injective (Continuous.ext_on denseRange_pure G.continuous G'.continuous ?_)
  rintro _ ⟨m, rfl⟩
  exact h m

/-- There is no bounded biorthogonal system in `C(βℕ)` of the following kind: functionals
`lam n`, uniformly bounded and tending to `0` pointwise, and functions `u k` with
`lam n (u k) = δ_{kn}` that are point-finite on `ℕ` and have uniformly bounded finite sums on
`ℕ`. This is the heart of Whitley's proof that `c₀` is not complemented in `ℓ_∞`. -/
theorem not_exists_biorthogonal (lam : ℕ → C(Ultrafilter ℕ, ℝ) →ₗ[ℝ] ℝ)
    (u : ℕ → C(Ultrafilter ℕ, ℝ)) (M C : ℝ) (hM : 0 ≤ M)
    (hbound : ∀ n g, |lam n g| ≤ M * ‖g‖)
    (hlim : ∀ g, Tendsto (fun n => lam n g) atTop (𝓝 0))
    (hbi : ∀ n k, lam n (u k) = if k = n then 1 else 0)
    (hfin : ∀ m : ℕ, {k | u k (pure m) ≠ 0}.Finite)
    (hsum : ∀ (K : Finset ℕ) (m : ℕ), |∑ k ∈ K, u k (pure m)| ≤ C) : False := by
  classical
  let b : Set ℕ → ℕ → ℝ := fun A m =>
    ∑ k ∈ (hfin m).toFinset, if k ∈ A then u k (pure m) else 0
  have hb : ∀ A m, |b A m| ≤ C := fun A m => by
    simpa only [b, Finset.sum_filter] using hsum ((hfin m).toFinset.filter (· ∈ A)) m
  choose G hG hGn using fun A => exists_extension_of_bounded (b A) C (hb A)
  let Θ : ℕ → Set ℕ → ℝ := fun n A => lam n (G A) - if n ∈ A then 1 else 0
  have hΘ : ∀ n, IsFinMeasure (Θ n) (M * C + 1) := fun n =>
    { bound := fun A => by
        have h1 : |lam n (G A)| ≤ M * C :=
          (hbound n (G A)).trans (mul_le_mul_of_nonneg_left (hGn A) hM)
        have h2 : |(if n ∈ A then (1 : ℝ) else 0)| ≤ 1 := by split_ifs <;> simp
        exact (abs_sub _ _).trans (add_le_add h1 h2)
      add := fun A B hAB => by
        have hGAB : G (A ∪ B) = G A + G B := ext_of_pure fun m => by
          rw [ContinuousMap.add_apply, hG, hG, hG, ← Finset.sum_add_distrib]
          refine Finset.sum_congr rfl fun k _ => ?_
          by_cases hkA : k ∈ A <;> by_cases hkB : k ∈ B
          · exact absurd hkB (disjoint_left.1 hAB hkA)
          all_goals simp [hkA, hkB]
        simp only [Θ, hGAB, map_add]
        by_cases hnA : n ∈ A <;> by_cases hnB : n ∈ B
        · exact absurd hnB (disjoint_left.1 hAB hnA)
        · simp [hnA, hnB]; ring
        · simp [hnA, hnB]; ring
        · simp [hnA, hnB]
      single := fun k => by
        have hGk : G {k} = u k := ext_of_pure fun m => by
          rw [hG]
          simp only [b, mem_singleton_iff, Finset.sum_ite_eq', Set.Finite.mem_toFinset,
            mem_ofPred_eq]
          split_ifs with hk
          · rfl
          · exact (not_not.1 hk).symm
        simp only [Θ, hGk, hbi, mem_singleton_iff]
        by_cases hkn : k = n
        · simp [hkn]
        · simp [hkn, Ne.symm hkn] }
  have had : ∀ x y : ℕ → ℕ, x ≠ y → (branch x ∩ branch y).Finite := fun x y h => branch_ad h
  have hcount : (⋃ n, {x : ℕ → ℕ | Θ n (branch x) ≠ 0}).Countable :=
    countable_iUnion fun n => (hΘ n).countable_ne_zero had
  have := uncountable_nat_fun
  obtain ⟨x, hx⟩ : ∃ x : ℕ → ℕ, x ∉ ⋃ n, {x : ℕ → ℕ | Θ n (branch x) ≠ 0} := by
    by_contra hall
    push Not at hall
    exact not_countable_univ (hcount.mono fun x _ => hall x)
  have hx' : ∀ n, lam n (G (branch x)) = if n ∈ branch x then 1 else 0 := fun n => by
    have : Θ n (branch x) = 0 := by
      by_contra hne
      exact hx (mem_iUnion.2 ⟨n, hne⟩)
    exact sub_eq_zero.1 this
  have hev : ∀ᶠ n in atTop, lam n (G (branch x)) < 1 :=
    (hlim (G (branch x))).eventually (gt_mem_nhds zero_lt_one)
  obtain ⟨n, hn, hlt⟩ : ∃ n, n ∈ branch x ∧ lam n (G (branch x)) < 1 :=
    ((Nat.frequently_atTop_iff_infinite.2 (branch_infinite x)).and_eventually hev).exists
  simp [hx' n, hn] at hlt

end TopologyByExample.Phillips
