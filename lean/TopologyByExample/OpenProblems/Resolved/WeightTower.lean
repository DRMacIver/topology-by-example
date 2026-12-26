/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Resolved.TowerTree
import TopologyByExample.OpenProblems.Resolved.CoherentFinite
import TopologyByExample.Spaces.OmegaOne
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# A `τ*`-cover of the Cantor space without a `γ`-subsequence

Give the number `n` the weight `1 / (n + 1)`. The sets of weight at most `1` form a closed subset
`K` of the Cantor space, so there is a continuous map `f` of the Cantor space onto `K`. Let `U n`
be the set of all `x` with `n ∉ f x`. Every infinite `S ⊆ ℕ` contains an infinite set in `K`, so no
infinite subsequence of the sets `U n` is a `γ`-cover. Under the continuum hypothesis there is a
tower of length `ω₁` of sets of infinite weight which contains, for each member of `K`, a set
disjoint from it, and this shows that the sets `U n` form a `τ*`-cover.

So the continuum hypothesis gives a negative answer to a question of B. Tsaban, Problem 7.7 in his
chapter of *Open Problems in Topology II* (TBE-OP-1755).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.WeightTower

open PathSpace

/-- The weight of a finite set of numbers. -/
private noncomputable def wt (c : Finset ℕ) : ℝ := ∑ n ∈ c, 1 / ((n : ℝ) + 1)

private theorem wt_mono {c d : Finset ℕ} (h : c ⊆ d) : wt c ≤ wt d :=
  Finset.sum_le_sum_of_subset_of_nonneg h fun _ _ _ ↦ by positivity

/-- The sets of infinite weight. -/
private def Fat (s : Set ℕ) : Prop := ∀ M : ℝ, ∃ c : Finset ℕ, (c : Set ℕ) ⊆ s ∧ M ≤ wt c

private theorem fat_univ : Fat univ := fun M ↦ by
  obtain ⟨n, hn⟩ := (Real.tendsto_sum_range_one_div_nat_succ_atTop.eventually_ge_atTop M).exists
  exact ⟨Finset.range n, subset_univ _, hn⟩

private theorem Fat.mono {s t : Set ℕ} (h : Fat s) (hst : s ⊆ t) : Fat t := fun M ↦
  (h M).imp fun _ hc ↦ ⟨hc.1.trans hst, hc.2⟩

private theorem Fat.sdiff {s B : Set ℕ} (h : Fat s) {N : ℝ}
    (hB : ∀ c : Finset ℕ, (c : Set ℕ) ⊆ B → wt c ≤ N) : Fat (s \ B) := fun M ↦ by
  classical
  obtain ⟨c, hc, hM⟩ := h (M + N)
  refine ⟨c.filter (· ∉ B), fun n hn ↦ ?_, ?_⟩
  · obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hn
    exact ⟨hc h1, h2⟩
  · have h1 := hB (c.filter (· ∈ B)) fun n hn ↦ (Finset.mem_filter.1 hn).2
    have h2 : wt (c.filter (· ∈ B)) + wt (c.filter (· ∉ B)) = wt c :=
      Finset.sum_filter_add_sum_filter_not c _ _
    linarith

private theorem Fat.sdiff_finite {s F : Set ℕ} (h : Fat s) (hF : F.Finite) : Fat (s \ F) :=
  h.sdiff (N := wt hF.toFinset) fun _ hc ↦ wt_mono fun _ hn ↦ hF.mem_toFinset.2 (hc hn)

private theorem Fat.of_almostSub {s t : Set ℕ} (h : Fat s) (hst : AlmostSub s t) : Fat t :=
  (h.sdiff_finite hst).mono fun _ hn ↦ by_contra fun hnt ↦ hn.2 ⟨hn.1, hnt⟩

private theorem Fat.infinite {s : Set ℕ} (h : Fat s) : s.Infinite := fun hfin ↦ by
  obtain ⟨c, hc, h1⟩ := h.sdiff_finite hfin 1
  rw [sdiff_self] at hc
  have : c = ∅ := by simpa using hc
  rw [this, wt, Finset.sum_empty] at h1
  linarith

/-- The step of the recursion. -/
private theorem exists_step {S : Set (Set ℕ)} (hS : S.Countable) (hf : ∀ s ∈ S, Fat s)
    (hl : ∀ s ∈ S, ∀ t ∈ S, AlmostSub s t ∨ AlmostSub t s) {B : Set ℕ}
    (hB : ∀ c : Finset ℕ, (c : Set ℕ) ⊆ B → wt c ≤ 1) :
    ∃ t, Fat t ∧ (∀ s ∈ S, AlmostSub t s) ∧ Disjoint t B := by
  classical
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨univ \ B, fat_univ.sdiff hB, by simp, disjoint_sdiff_left⟩
  obtain ⟨s, rfl⟩ := hS.exists_eq_range hne
  have h1 (n : ℕ) : ∃ m ≤ n, ∀ i ≤ n, AlmostSub (s m) (s i) := by
    induction n with
    | zero => exact ⟨0, le_rfl, fun i hi ↦ by rw [Nat.le_zero.1 hi]; exact .refl _⟩
    | succ n ih =>
      obtain ⟨m, hm, h⟩ := ih
      rcases hl _ (mem_range_self m) _ (mem_range_self (n + 1)) with h' | h'
      · refine ⟨m, by omega, fun i hi ↦ ?_⟩
        rcases Nat.le_succ_iff.1 hi with hi | rfl
        exacts [h i hi, h']
      · refine ⟨n + 1, le_rfl, fun i hi ↦ ?_⟩
        rcases Nat.le_succ_iff.1 hi with hi | rfl
        exacts [h'.trans (h i hi), .refl _]
  have h2 (n : ℕ) : ∃ c : Finset ℕ, (c : Set ℕ) ⊆ (⋂ i ∈ Iic n, s i) \ B ∧ (n : ℝ) ≤ wt c := by
    obtain ⟨m, -, h⟩ := h1 n
    refine (hf _ (mem_range_self m)).of_almostSub (t := ⋂ i ∈ Iic n, s i) ?_ |>.sdiff hB n
    refine ((finite_Iic n).biUnion fun i hi ↦ h i hi).subset fun x hx ↦ ?_
    have h3 := hx.2
    simp only [mem_iInter, not_forall] at h3
    obtain ⟨i, hi, hxi⟩ := h3
    exact mem_iUnion₂.2 ⟨i, hi, hx.1, hxi⟩
  choose c hc hcw using h2
  refine ⟨⋃ n, c n, fun M ↦ ?_, ?_, disjoint_left.2 fun x hx hxB ↦ ?_⟩
  · obtain ⟨n, hn⟩ := exists_nat_ge M
    exact ⟨c n, subset_iUnion (fun n ↦ (c n : Set ℕ)) n, hn.trans (hcw n)⟩
  · rintro _ ⟨i, rfl⟩
    refine ((finite_Iio i).biUnion fun n _ ↦ (c n).finite_toSet).subset fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx.1
    refine mem_iUnion₂.2 ⟨n, ?_, hn⟩
    by_contra h
    exact hx.2 (mem_iInter₂.1 (hc n hn).1 i (mem_Iic.2 (not_lt.1 h)))
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    exact (hc n hn).2 hxB

/-- A tower of sets of infinite weight avoiding given sets of weight at most `1`. -/
private theorem exists_tower (B : OmegaOne → Set ℕ)
    (hB : ∀ α, ∀ c : Finset ℕ, (c : Set ℕ) ⊆ B α → wt c ≤ 1) :
    ∃ A : OmegaOne → Set ℕ, (∀ α, Fat (A α)) ∧ (∀ β α, β < α → AlmostSub (A α) (A β)) ∧
      ∀ α, Disjoint (A α) (B α) := by
  obtain ⟨A, hA⟩ := CoherentFinite.exists_rec (I := OmegaOne) (T := Set ℕ)
    (fun α A ↦ Fat (A α) ∧ (∀ β < α, AlmostSub (A α) (A β)) ∧ Disjoint (A α) (B α))
    (fun α f g h ↦ by
      rintro ⟨h1, h2, h3⟩
      rw [h α le_rfl] at h1 h3
      exact ⟨h1, fun β hβ ↦ by rw [← h α le_rfl, ← h β hβ.le]; exact h2 β hβ, h3⟩)
    fun α f hf ↦ by
      obtain ⟨t, h1, h2, h3⟩ := exists_step (S := f '' Iio α) ((OmegaOne.countable_Iio α).image f)
        (by rintro _ ⟨β, hβ, rfl⟩; exact (hf β hβ).1)
        (by
          rintro _ ⟨β, hβ, rfl⟩ _ ⟨γ, hγ, rfl⟩
          rcases lt_trichotomy β γ with h | rfl | h
          exacts [Or.inr ((hf γ hγ).2.1 β h), Or.inl (.refl _), Or.inl ((hf β hβ).2.1 γ h)])
        (hB α)
      refine ⟨t, ?_⟩
      rw [Function.update_self]
      refine ⟨h1, fun β hβ ↦ ?_, h3⟩
      rw [Function.update_of_ne hβ.ne]
      exact h2 _ (mem_image_of_mem f hβ)
  exact ⟨A, fun α ↦ (hA α).1, fun β α h ↦ (hA α).2.1 β h, fun α ↦ (hA α).2.2⟩

/-- Every infinite set contains an infinite set of weight at most `1`. -/
private theorem exists_light {S : Set ℕ} (hS : S.Infinite) :
    ∃ B ⊆ S, B.Infinite ∧ ∀ c : Finset ℕ, (c : Set ℕ) ⊆ B → wt c ≤ 1 := by
  classical
  obtain ⟨φ, hφ, h⟩ := extraction_forall_of_frequently
    (P := fun k n ↦ n ∈ S ∧ 2 ^ (k + 1) ≤ n) fun k ↦
      (Nat.frequently_atTop_iff_infinite.2 hS).and_eventually (eventually_ge_atTop _)
  refine ⟨range φ, range_subset_iff.2 fun k ↦ (h k).1, infinite_range_of_injective hφ.injective,
    fun c hc ↦ ?_⟩
  obtain ⟨c', rfl⟩ : ∃ c' : Finset ℕ, c'.image φ = c :=
    ⟨c.preimage φ hφ.injective.injOn, by
      rw [Finset.image_preimage, Finset.filter_true_of_mem fun x hx ↦ hc hx]⟩
  rw [wt, Finset.sum_image hφ.injective.injOn]
  refine (Finset.sum_le_sum fun k _ ↦ ?_).trans
    (sum_le_hasSum c' (fun k _ ↦ by positivity) (hasSum_geometric_two' 1))
  rw [div_div, ← pow_succ']
  refine one_div_le_one_div_of_le (by positivity) ?_
  have : ((2 ^ (k + 1) : ℕ) : ℝ) ≤ φ k := Nat.cast_le.2 (h k).2
  push_cast at this
  linarith

/-- TBE-OP-1755 fails under the continuum hypothesis. -/
theorem not_op1755_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ Opit2Ch01To17.TsabanCantorSetTauStarToGamma := by
  intro hall
  let K : Set (ℕ → Bool) := {b | ∀ c : Finset ℕ, (c : Set ℕ) ⊆ {n | b n = true} → wt c ≤ 1}
  have hK : IsClosed K := by
    have : K = ⋂ (c : Finset ℕ) (_ : ¬ wt c ≤ 1), {b | (c : Set ℕ) ⊆ {n | b n = true}}ᶜ := by
      ext b
      simp only [K, mem_ofPred_eq, mem_iInter, mem_compl_iff]
      exact forall_congr' fun c ↦ not_imp_not.symm
    rw [this]
    refine isClosed_iInter fun c ↦ isClosed_iInter fun _ ↦ IsOpen.isClosed_compl ?_
    have h1 : {b : ℕ → Bool | (c : Set ℕ) ⊆ {n | b n = true}} =
        ⋂ n ∈ c, {b | b n = true} := by
      ext b
      simp [subset_def]
    rw [h1]
    exact isOpen_biInter_finset fun n _ ↦
      (isOpen_discrete {true}).preimage (continuous_apply (A := fun _ ↦ Bool) n)
  have hne : K.Nonempty := ⟨fun _ ↦ false, fun c hc ↦ by
    have : c = ∅ := by simpa using hc
    rw [this, wt, Finset.sum_empty]
    exact zero_le_one⟩
  obtain ⟨f, hfK, hfr, hfc⟩ := PiNat.exists_retraction_of_isClosed hK hne
  have hfm (x : ℕ → Bool) : f x ∈ K := hfr ▸ mem_range_self x
  -- the tower
  have hsize : #(ℕ → Bool) ≤ #OmegaOne := by
    rw [← power_def, mk_bool, mk_nat, two_power_aleph0, hCH]
    simp [OmegaOne]
  obtain ⟨e⟩ := Cardinal.le_def _ _ |>.1 hsize
  have hinv (x : ℕ → Bool) : Function.invFun e (e x) = x :=
    Function.leftInverse_invFun e.injective x
  obtain ⟨A, hAf, hAt, hAd⟩ := exists_tower
    (fun α ↦ {n | f (Function.invFun e α) n = true}) fun α ↦ hfm _
  have hU (n : ℕ) : IsOpen {x | f x n = false} ∧ {x | f x n = false} ≠ Set.univ := by
    refine ⟨(isOpen_discrete {false}).preimage
      ((continuous_apply (A := fun _ ↦ Bool) n).comp hfc), fun h ↦ ?_⟩
    have hnK : (fun m ↦ decide (m = n)) ∈ K := fun c hc ↦ by
      have h1 : c ⊆ {n} := fun m hm ↦ by simpa using hc hm
      refine (wt_mono h1).trans ?_
      rw [wt, Finset.sum_singleton]
      exact div_le_one_of_le₀ (by linarith [Nat.cast_nonneg (α := ℝ) n]) (by positivity)
    have h2 : f (fun m ↦ decide (m = n)) n = false := h.superset (mem_univ _)
    rw [hfK _ hnK] at h2
    simp at h2
  have hsub (x : ℕ → Bool) : A (e x) ⊆ {n | x ∈ {x | f x n = false}} := fun n hn ↦ by
    have h1 := disjoint_left.1 (hAd (e x)) hn
    rw [hinv] at h1
    simpa using h1
  have hlin (x y : ℕ → Bool) : (A (e x) \ A (e y)).Finite ∨ (A (e y) \ A (e x)).Finite := by
    rcases lt_trichotomy (e x) (e y) with h | h | h
    · exact Or.inr (hAt _ _ h)
    · rw [h]
      exact Or.inl (AlmostSub.refl _)
    · exact Or.inl (hAt _ _ h)
  obtain ⟨S, hS, hSf⟩ := hall (fun n ↦ {x | f x n = false}) hU
    (fun x ↦ (hAf (e x)).infinite.mono (hsub x))
    ⟨fun x ↦ A (e x), fun x ↦ ⟨(hAf _).infinite, hsub x⟩, hlin⟩
  obtain ⟨B, hBS, hBi, hBw⟩ := exists_light hS
  classical
  have hBK : (fun n ↦ decide (n ∈ B)) ∈ K := by simpa [K] using hBw
  refine hBi ((hSf fun n ↦ decide (n ∈ B)).subset fun n hn ↦ ⟨hBS hn, ?_⟩)
  change ¬ f (fun n ↦ decide (n ∈ B)) n = false
  rw [hfK _ hBK]
  simpa using hn

end TopologyByExample.OpenProblems.Resolved.WeightTower

end
