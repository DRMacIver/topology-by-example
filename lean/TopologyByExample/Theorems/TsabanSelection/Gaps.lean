/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerNotHurewicz

/-!
# Capturing Cantor sequences by gaps in their supports

An open set covering all words of length k followed by zeros contains every sequence whose
support misses a suitable interval starting at k. An unbounded family has some support
missing infinitely many prescribed intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Function

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- A half-open interval missing a subset of the natural numbers. -/
def Gap (A : Set ℕ) (k l : ℕ) : Prop := ∀ i ∈ A, k ≤ i → i < l → False

variable {A B : Set ℕ}

/-- For an almost subset, every sufficiently late gap of the larger set is still a gap. -/
theorem Gap.of_almostSubset (h : B ⊆* A) :
    ∀ᶠ k in atTop, ∀ l, Gap A k l → Gap B k l := by
  obtain ⟨m, hm⟩ := (almostSubset_iff.mp h).bddAbove
  filter_upwards [eventually_gt_atTop m] with k hk l hg i hi hki hil
  exact hg i (by_contradiction fun h' ↦ hk.not_ge (hki.trans (hm ⟨hi, h'⟩))) hki hil

/-- Every sufficiently late interval misses any fixed finite set. -/
theorem Gap.of_finite (h : A.Finite) : ∀ᶠ k in atTop, ∀ l, Gap A k l := by
  obtain ⟨m, hm⟩ := h.bddAbove
  filter_upwards [eventually_gt_atTop m] with k hk l i hi hki _
  exact hk.not_ge (hki.trans (hm hi))

private theorem bound_of_no_gaps {f g : ℕ → ℕ} (hf : StrictMono f)
    (hg : ¬∃ᶠ n in atTop, Gap (range f) n (g n)) (p : ℕ → ℕ) (hp : StrictMono p)
    (hs : ∀ i, g (p i) ≤ p (i + 1)) :
    ∀ᶠ n in atTop, f n ≤ p (2 * n + 1) := by
  obtain ⟨N, hn⟩ := eventually_atTop.mp (not_frequently.mp hg)
  have hit (i) (hi : N ≤ i) : ∃ j, p i ≤ f j ∧ f j < p (i + 1) := by
    by_contra! h
    apply hn (p i) (hi.trans (hp.id_le i))
    rintro _ ⟨j, rfl⟩ hj hlt
    exact (h j hj).not_gt (hlt.trans_le (hs i))
  have hbound (n) : f n < p (N + n + 1) := by
    induction n with
    | zero =>
      obtain ⟨j, _, hj⟩ := hit N le_rfl
      exact (hf.monotone (Nat.zero_le j)).trans_lt hj
    | succ n ih =>
      obtain ⟨j, hj, hj'⟩ := hit (N + n + 1) (by omega)
      have hnj := hf.lt_iff_lt.mp (ih.trans_le hj)
      exact (hf.monotone hnj).trans_lt hj'
  filter_upwards [eventually_ge_atTop N] with n h
  exact (hbound n).le.trans (hp.monotone (by omega))

/-- Some member of an unbounded family of increasing enumerations has arbitrarily
late gaps of any prescribed lengths. -/
theorem exists_frequent_gaps {J : Type} {f : J → ℕ → ℕ} (hf : ∀ a, StrictMono (f a))
    (hu : IsUnbounded (range f)) (g : ℕ → ℕ) :
    ∃ a, ∃ᶠ k in atTop, Gap (range (f a)) k (g k) := by
  by_contra! h
  let p : ℕ → ℕ := Nat.rec 0 (fun _ i ↦ max i (g i) + 1)
  have hp : StrictMono p := strictMono_nat_of_lt_succ fun i ↦
    Nat.lt_succ_of_le (le_max_left _ _)
  have hs (i) : g (p i) ≤ p (i + 1) := (le_max_right _ _).trans (Nat.le_succ _)
  apply hu
  refine ⟨fun n ↦ p (2 * n + 1), ?_⟩
  rintro _ ⟨a, rfl⟩
  exact bound_of_no_gaps (hf a) (not_frequently.mpr (h a)) p hp hs

private def pad {k : ℕ} (w : Fin k → Bool) (i : ℕ) : Bool :=
  if hi : i < k then w ⟨i, hi⟩ else false

private theorem pad_mem {k : ℕ} (w : Fin k → Bool) : pad w ∈ finiteSupport := by
  apply (finite_Iio k).subset
  intro i hi
  by_contra h
  have hn : ¬i < k := h
  exact Bool.false_ne_true (by simpa only [pad, dite_eq_right hn] using
    (show pad w i = true from hi))

/-- From an open sequence eventually covering every finite support, one may choose
a term with arbitrarily large index containing all points with a specified gap. -/
theorem exists_capture {U : ℕ → Set (ℕ → Bool)} (ho : ∀ i, IsOpen (U i))
    (he : ∀ x ∈ finiteSupport, ∀ᶠ i in atTop, x ∈ U i) (k r : ℕ) :
    ∃ i ≥ r, ∃ l > k, ∀ x, Gap (support x) k l → x ∈ U i := by
  classical
  have hgood : ∀ᶠ i in atTop, ∀ w : Fin k → Bool, pad w ∈ U i :=
    eventually_all.mpr fun w ↦ he _ (pad_mem w)
  obtain ⟨i, hi, hwi⟩ := ((eventually_ge_atTop r).and hgood).exists
  have h (w : Fin k → Bool) : ∃ d, ∀ x : ℕ → Bool, (∀ j < d, x j = pad w j) → x ∈ U i := by
    obtain ⟨_, ⟨z, d, rfl⟩, hw, hz⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open
        (hwi w) (ho i)
    exact ⟨d, fun x hx ↦ hz fun j hj ↦ (hx j hj).trans (hw j hj)⟩
  choose d hd using h
  let l := max (k + 1) (Finset.univ.sup d)
  refine ⟨i, hi, l, lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _), fun x hx ↦ ?_⟩
  let w : Fin k → Bool := fun j ↦ x j.val
  apply hd w
  intro j hj
  by_cases hjk : j < k
  · simp only [pad, dite_eq_left hjk, w]
  · have hjl : j < l := hj.trans_le ((Finset.le_sup (f := d) (Finset.mem_univ w)).trans
      (le_max_right _ _))
    have hn : x j ≠ true := fun h' ↦ hx j h' (le_of_not_gt hjk) hjl
    simp only [pad, dite_eq_right hjk, Bool.eq_false_iff.mpr hn]

end TopologyByExample.ScaleSets
