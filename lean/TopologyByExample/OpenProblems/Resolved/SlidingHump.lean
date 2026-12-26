/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.MADPsiSpace
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Analysis.Normed.Operator.Basic

/-!
# A sliding hump lemma for functionals on bounded sequences

Let `ψ k` be bounded linear functionals on the space of bounded sequences and let `E j` be pairwise
disjoint sets of natural numbers. There is an infinite set `L` such that for each `k` the values of
`ψ k` at the unions of the sets `E j`, `j ∈ L`, `j ≥ m`, tend to `0`: this holds for all but
countably many members `L` of an almost disjoint family. This gives a sliding hump lemma, which is
used for the theorems of Nikodým and Grothendieck on the space of bounded sequences.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal
open scoped BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Resolved.BetaNatOperators

/-- The indicator function of a set of natural numbers. -/
noncomputable def ind (A : Set ℕ) : ℕ →ᵇ ℝ :=
  BoundedContinuousFunction.ofNormedAddCommGroup (A.indicator fun _ ↦ 1)
    continuous_of_discreteTopology 1 fun n ↦ by
      by_cases h : n ∈ A <;> simp [h]

theorem ind_apply (A : Set ℕ) (n : ℕ) : ind A n = A.indicator (fun _ ↦ (1 : ℝ)) n := rfl

theorem ind_of_mem {A : Set ℕ} {n : ℕ} (h : n ∈ A) : ind A n = 1 := by
  rw [ind_apply, indicator_of_mem h]

theorem ind_of_notMem {A : Set ℕ} {n : ℕ} (h : n ∉ A) : ind A n = 0 := by
  rw [ind_apply, indicator_of_notMem h]

theorem ind_union {A B : Set ℕ} (h : Disjoint A B) : ind (A ∪ B) = ind A + ind B := by
  ext n
  rw [add_apply]
  by_cases hA : n ∈ A
  · rw [ind_of_mem (Or.inl hA), ind_of_mem hA, ind_of_notMem (disjoint_left.1 h hA), add_zero]
  · by_cases hB : n ∈ B
    · rw [ind_of_mem (Or.inr hB), ind_of_notMem hA, ind_of_mem hB, zero_add]
    · rw [ind_of_notMem (fun h ↦ h.elim hA hB : n ∉ A ∪ B), ind_of_notMem hA,
        ind_of_notMem hB, add_zero]

theorem ind_empty : ind ∅ = 0 := by
  ext n
  exact ind_of_notMem (notMem_empty n)

/-- The sum of the absolute values of a functional at pairwise disjoint sets, with coefficients. -/
theorem sum_le_norm {ι : Type} (ψ : (ℕ →ᵇ ℝ) →L[ℝ] ℝ) (G : Finset ι) (E : ι → Set ℕ)
    (hE : (G : Set ι).PairwiseDisjoint E) (c : ι → ℝ) (hc : ∀ i, |c i| ≤ 1) :
    |∑ i ∈ G, c i * ψ (ind (E i))| ≤ ‖ψ‖ := by
  classical
  have h1 : ∑ i ∈ G, c i * ψ (ind (E i)) = ψ (∑ i ∈ G, c i • ind (E i)) := by
    simp [map_sum, map_smul]
  have h2 : ‖∑ i ∈ G, c i • ind (E i)‖ ≤ 1 := by
    refine (BoundedContinuousFunction.norm_le zero_le_one).2 fun n ↦ ?_
    rw [sum_apply, Real.norm_eq_abs]
    by_cases hn : ∃ i ∈ G, n ∈ E i
    · obtain ⟨i, hi, hni⟩ := hn
      rw [Finset.sum_eq_single_of_mem i hi fun j hj hji ↦ ?_]
      · rw [smul_apply, ind_of_mem hni, smul_eq_mul, mul_one]
        exact hc i
      · rw [smul_apply, ind_of_notMem, smul_zero]
        exact fun h ↦ disjoint_left.1 (hE hj hi hji) h hni
    · push Not at hn
      rw [Finset.sum_eq_zero fun i hi ↦ by
        rw [smul_apply, ind_of_notMem (hn i hi), smul_zero], abs_zero]
      exact zero_le_one
  rw [h1, ← Real.norm_eq_abs]
  exact (ψ.le_opNorm _).trans (mul_le_of_le_one_right (norm_nonneg _) h2)

theorem sum_abs_le_norm {ι : Type} (ψ : (ℕ →ᵇ ℝ) →L[ℝ] ℝ) (G : Finset ι) (E : ι → Set ℕ)
    (hE : (G : Set ι).PairwiseDisjoint E) : ∑ i ∈ G, |ψ (ind (E i))| ≤ ‖ψ‖ := by
  refine le_trans (le_of_eq ?_) ((le_abs_self _).trans (sum_le_norm ψ G E hE
    (fun i ↦ SignType.sign (ψ (ind (E i)))) fun i ↦ ?_))
  · exact Finset.sum_congr rfl fun i _ ↦ (sign_mul_self _).symm
  · rcases lt_trichotomy (ψ (ind (E i))) 0 with h | h | h
    · simp [sign_neg h]
    · simp [h]
    · simp [sign_pos h]

/-- The union of the sets `E j`, `j ∈ F`. -/
def join (E : ℕ → Set ℕ) (F : Set ℕ) : Set ℕ := ⋃ j ∈ F, E j

theorem disjoint_join {E : ℕ → Set ℕ} (hE : Pairwise fun i j ↦ Disjoint (E i) (E j)) {F F' : Set ℕ}
    (h : Disjoint F F') : Disjoint (join E F) (join E F') :=
  disjoint_iUnion₂_left.2 fun _ hi ↦ disjoint_iUnion₂_right.2 fun _ hj ↦
    hE fun hij ↦ disjoint_left.1 h hi (hij ▸ hj)

/-- There is an infinite set of indices on which the tails are small for countably many
functionals. -/
theorem exists_small_tails (ψ : ℕ → (ℕ →ᵇ ℝ) →L[ℝ] ℝ) {E : ℕ → Set ℕ}
    (hE : Pairwise fun i j ↦ Disjoint (E i) (E j)) :
    ∃ L : Set ℕ, L.Infinite ∧ ∀ k, ∀ δ > 0, ∃ m, ∀ F ⊆ L, (∀ j ∈ F, m ≤ j) →
      |ψ k (ind (join E F))| ≤ δ := by
  classical
  obtain ⟨𝒜, hunc, hinf, had⟩ : ∃ 𝒜 : Set (Set ℕ), ¬ 𝒜.Countable ∧ (∀ A ∈ 𝒜, A.Infinite) ∧
      ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, A ≠ B → (A ∩ B).Finite := by
    refine ⟨binaryBranchFamily, fun h ↦ ?_,
      almostDisjoint_binaryBranchFamily.infinite_members,
      fun A hA B hB hAB ↦ almostDisjoint_binaryBranchFamily.finite_inter hA hB hAB⟩
    have : Uncountable (ℕ → Bool) := Cardinal.aleph0_lt_mk_iff.1 (by
      simpa using Cardinal.cantor Cardinal.aleph0)
    exact not_countable (countable_univ_iff.1
      (countable_of_injective_of_countable_image injective_binaryBranch.injOn
        (h.mono (image_subset_range _ _))))
  let bad (k d : ℕ) : Set (Set ℕ) := {A ∈ 𝒜 | ∀ m, ∃ F ⊆ A, (∀ j ∈ F, m ≤ j) ∧
    1 / ((d : ℝ) + 1) < |ψ k (ind (join E F))|}
  have hbad (k d) : (bad k d).Finite := by
    by_contra hcon
    obtain ⟨n, hn⟩ := exists_nat_gt (‖ψ k‖ * ((d : ℝ) + 1))
    obtain ⟨G, hG, hGn⟩ := Set.Infinite.exists_subset_card_eq hcon n
    obtain ⟨m, hm⟩ : ∃ m, ∀ A ∈ G, ∀ B ∈ G, A ≠ B → ∀ x ∈ A ∩ B, x < m := by
      have h1 : (⋃ A ∈ G, ⋃ B ∈ G.erase A, A ∩ B).Finite :=
        G.finite_toSet.biUnion fun A hA ↦ (G.erase A).finite_toSet.biUnion fun B hB ↦
          had A (hG hA).1 B (hG (Finset.mem_of_mem_erase hB)).1 (Finset.ne_of_mem_erase hB).symm
      obtain ⟨m, hm⟩ := h1.bddAbove
      refine ⟨m + 1, fun A hA B hB hAB x hx ↦ Nat.lt_succ_of_le (hm ?_)⟩
      exact mem_iUnion₂.2 ⟨A, hA, mem_iUnion₂.2 ⟨B, Finset.mem_erase.2 ⟨hAB.symm, hB⟩, hx⟩⟩
    have h2 (A : Set ℕ) : ∃ F ⊆ A, (∀ j ∈ F, m ≤ j) ∧ (A ∈ G →
        1 / ((d : ℝ) + 1) < |ψ k (ind (join E F))|) := by
      by_cases hA : A ∈ G
      · obtain ⟨F, hF, hFm, h3⟩ := (hG hA).2 m
        exact ⟨F, hF, hFm, fun _ ↦ h3⟩
      · exact ⟨∅, empty_subset _, by simp, fun h ↦ absurd h hA⟩
    choose F hF hFm hFψ using h2
    have h3 := sum_abs_le_norm (ψ k) G (fun A ↦ join E (F A)) fun A hA B hB hAB ↦
      disjoint_join hE (disjoint_left.2 fun x hxA hxB ↦
        absurd (hm A hA B hB hAB x ⟨hF A hxA, hF B hxB⟩) (not_lt.2 (hFm A x hxA)))
    have h4 : (G.card : ℝ) * (1 / ((d : ℝ) + 1)) ≤ ‖ψ k‖ := by
      refine le_trans ?_ h3
      rw [← nsmul_eq_mul]
      exact Finset.card_nsmul_le_sum _ _ _ fun A hA ↦ (hFψ A hA).le
    rw [hGn, mul_one_div, div_le_iff₀ (by positivity)] at h4
    exact absurd hn (not_lt.2 h4)
  obtain ⟨L, hL, hLbad⟩ : ∃ L ∈ 𝒜, L ∉ ⋃ k, ⋃ d, bad k d := by
    by_contra! hcon
    exact hunc ((countable_iUnion fun k ↦ countable_iUnion fun d ↦
      (hbad k d).countable).mono hcon)
  refine ⟨L, hinf L hL, fun k δ hδ ↦ ?_⟩
  obtain ⟨d, hd⟩ := exists_nat_one_div_lt hδ
  by_contra! hcon
  refine hLbad (mem_iUnion₂.2 ⟨k, d, hL, fun m ↦ ?_⟩)
  obtain ⟨F, hF, hFm, h⟩ := hcon m
  exact ⟨F, hF, hFm, hd.trans h⟩

/-- **Sliding hump lemma.** Suppose that `|ψ k (E k)|` exceeds `|ψ k (⋃ j ∈ F, E j)|` by at least
`b k`, for each finite `F` and all large `k`. Then there is a set `A` with
`|ψ k A| ≥ b k - δ` for infinitely many `k`. -/
theorem exists_hump (ψ : ℕ → (ℕ →ᵇ ℝ) →L[ℝ] ℝ) {E : ℕ → Set ℕ}
    (hE : Pairwise fun i j ↦ Disjoint (E i) (E j)) (b : ℕ → ℝ) {δ : ℝ} (hδ : 0 < δ)
    (h : ∀ F : Finset ℕ, ∃ m, ∀ k ≥ m,
      b k ≤ |ψ k (ind (E k))| - |ψ k (ind (join E F))|) :
    ∃ A : Set ℕ, ∀ m, ∃ k ≥ m, b k - δ ≤ |ψ k (ind A)| := by
  classical
  obtain ⟨L, hL, htail⟩ := exists_small_tails ψ hE
  choose t ht using fun k ↦ htail k δ hδ
  choose r hr using h
  let g (k : ℕ) : ℕ := (Finset.range (k + 1)).powerset.sup r
  obtain ⟨κ, hκ, hκ'⟩ := exists_seq_of_forall_finset_exists (fun k ↦ k ∈ L ∧ r ∅ ≤ k)
    (fun k l ↦ k < l ∧ t k ≤ l ∧ g k ≤ l) fun s _ ↦ by
      obtain ⟨l, hl, hl'⟩ := hL.exists_gt (max (r ∅) (s.sup fun k ↦ max k (max (t k) (g k))))
      have h1 (k) (hk : k ∈ s) := Finset.le_sup (f := fun k ↦ max k (max (t k) (g k))) hk
      refine ⟨l, ⟨hl, (le_max_left _ _).trans hl'.le⟩, fun k hk ↦ ?_⟩
      have h2 := (h1 k hk).trans_lt ((le_max_right _ _).trans_lt hl')
      simp only [max_lt_iff] at h2
      exact ⟨h2.1, h2.2.1.le, h2.2.2.le⟩
  have hmono : StrictMono κ := fun i j hij ↦ (hκ' i j hij).1
  refine ⟨join E (range κ), fun m ↦ ⟨κ m, hmono.le_apply, ?_⟩⟩
  let P : Finset ℕ := (Finset.range m).image κ
  have h1 : range κ = (P : Set ℕ) ∪ ({κ m} ∪ κ '' Ioi m) := by
    ext x
    constructor
    · rintro ⟨i, rfl⟩
      rcases lt_trichotomy i m with h | rfl | h
      · exact Or.inl (Finset.mem_coe.2 (Finset.mem_image_of_mem κ (Finset.mem_range.2 h)))
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr ⟨i, h, rfl⟩)
    · rintro (h | rfl | ⟨i, -, rfl⟩)
      · obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 h)
        exact mem_range_self i
      · exact mem_range_self m
      · exact mem_range_self i
  have hd1 : Disjoint ({κ m} : Set ℕ) (κ '' Ioi m) := by
    refine disjoint_singleton_left.2 ?_
    rintro ⟨i, hi, him⟩
    exact (ne_of_gt hi) (hmono.injective him)
  have hd2 : Disjoint (P : Set ℕ) ({κ m} ∪ κ '' Ioi m) := by
    refine disjoint_left.2 fun x hx hx' ↦ ?_
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hx)
    have hi' := Finset.mem_range.1 hi
    rcases hx' with h | ⟨j, hj, hji⟩
    · exact hi'.ne (hmono.injective h)
    · have h2 := hmono.injective hji
      have h3 : m < j := hj
      omega
  have h2 : ind (join E (range κ)) =
      ind (join E P) + (ind (E (κ m)) + ind (join E (κ '' Ioi m))) := by
    rw [h1, join, biUnion_union, biUnion_union, biUnion_singleton]
    change ind (join E P ∪ (E (κ m) ∪ join E (κ '' Ioi m))) = _
    have h3 : join E {κ m} = E (κ m) := biUnion_singleton _ _
    have h4 := disjoint_join hE hd1
    have h5 := disjoint_join hE hd2
    rw [h3] at h4
    have h6 : join E ({κ m} ∪ κ '' Ioi m) = E (κ m) ∪ join E (κ '' Ioi m) := by
      rw [join, biUnion_union, biUnion_singleton]
      rfl
    rw [h6] at h5
    rw [ind_union h5, ind_union h4]
  have h3 : |ψ (κ m) (ind (join E (κ '' Ioi m)))| ≤ δ := by
    refine ht (κ m) _ ?_ ?_
    · rintro _ ⟨i, -, rfl⟩
      exact (hκ i).1
    · rintro _ ⟨i, hi, rfl⟩
      exact (hκ' m i hi).2.1
  have h4 : r P ≤ κ m := by
    rcases m with _ | m
    · exact (hκ 0).2
    · refine le_trans ?_ (hκ' m (m + 1) m.lt_succ_self).2.2
      refine Finset.le_sup (f := r) (Finset.mem_powerset.2 fun x hx ↦ ?_)
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hx
      exact Finset.mem_range.2 (Nat.lt_succ_of_le
        (hmono.monotone (Nat.le_of_lt_succ (Finset.mem_range.1 hi))))
  have h5 := hr P (κ m) h4
  rw [h2, map_add, map_add]
  have h6 := abs_sub_abs_le_abs_sub (ψ (κ m) (ind (E (κ m))))
    (-(ψ (κ m) (ind (join E P)) + ψ (κ m) (ind (join E (κ '' Ioi m)))))
  rw [abs_neg] at h6
  have h7 := abs_add_le (ψ (κ m) (ind (join E P))) (ψ (κ m) (ind (join E (κ '' Ioi m))))
  have h8 : ψ (κ m) (ind (E (κ m))) -
      -(ψ (κ m) (ind (join E P)) + ψ (κ m) (ind (join E (κ '' Ioi m)))) =
      ψ (κ m) (ind (join E P)) +
        (ψ (κ m) (ind (E (κ m))) + ψ (κ m) (ind (join E (κ '' Ioi m)))) := by ring
  rw [h8] at h6
  linarith

end TopologyByExample.OpenProblems.Resolved.BetaNatOperators

end
