/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import TopologyByExample.Forcing.RandomAutomorphisms.Hitting

/-!
# Averages over groups of random points

Consequences of the results on finite weighted sets for random variables with finitely many values
on a finite measure space.

* `measure_ne_le`: if the points `p k` and `p' k` give, for each set `β`, the same answers except on
  a set of measure `ε`, then they are equal for all `k` except on a set of measure `2 ε`.
* `measure_card_ge`: if many events have measure at least `a`, then many of them occur at the same
  time with a positive probability.
* `exists_set_hitting`: there is a finite set which contains a given random point with a small
  probability only, and which meets a random set with many elements with a high probability.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe v

namespace TopologyByExample.RandomAutomorphisms

open MeasureTheory

variable {Ω : Type v} [MeasurableSpace Ω] {μ : Measure Ω}

/-- The weight of a set of values of a random variable with finitely many values. -/
theorem weight_map [IsFiniteMeasure μ] {Y : Type*} [Fintype Y] {f : Ω → Y}
    (hf : ∀ y, MeasurableSet (f ⁻¹' {y})) (p : Y → Prop) :
    weight (fun y ↦ μ.real (f ⁻¹' {y})) p = μ.real {ω | p (f ω)} := by
  classical
  have h := sum_measureReal_preimage_singleton (μ := μ) (f := f) (Finset.univ.filter p)
    fun y _ ↦ hf y
  rw [weight, ← Finset.sum_filter]
  convert h using 2
  ext ω
  simp

private theorem measurableSet_pi {ι X : Type*} [Finite ι] {f : Ω → ι → X}
    (hf : ∀ i x, MeasurableSet {ω | f ω i = x}) (y : ι → X) : MeasurableSet (f ⁻¹' {y}) := by
  have h : f ⁻¹' {y} = ⋂ i, {ω | f ω i = y i} := by
    ext ω
    simp [funext_iff]
  rw [h]
  exact .iInter fun i ↦ hf i _

/-- Random points which are not told apart by any finite set are equal, except on a small set. -/
theorem measure_ne_le [IsFiniteMeasure μ] {J T : Finset ℕ} {p p' : ℕ → Ω → ℕ}
    (hp : ∀ k ω, k ∈ J → p k ω ∈ T) (hp' : ∀ k ω, k ∈ J → p' k ω ∈ T)
    (hm : ∀ k n, MeasurableSet {ω | p k ω = n}) (hm' : ∀ k n, MeasurableSet {ω | p' k ω = n})
    {ε : ℝ} (h : ∀ β ⊆ T, μ.real {ω | ∃ k ∈ J, ¬ (p k ω ∈ β ↔ p' k ω ∈ β)} ≤ ε) :
    μ.real {ω | ∃ k ∈ J, p k ω ≠ p' k ω} ≤ 2 * ε := by
  classical
  let X := {n // n ∈ T}
  let K := {k // k ∈ J}
  let f : Ω → K → X × X := fun ω k ↦
    (⟨p k.val ω, hp _ _ k.property⟩, ⟨p' k.val ω, hp' _ _ k.property⟩)
  have hf : ∀ y, MeasurableSet (f ⁻¹' {y}) := by
    refine measurableSet_pi fun k x ↦ ?_
    have : {ω | f ω k = x} = {ω | p k.val ω = x.1.val} ∩ {ω | p' k.val ω = x.2.val} := by
      ext ω
      exact Prod.ext_iff.trans (and_congr Subtype.ext_iff Subtype.ext_iff)
    rw [this]
    exact (hm _ _).inter (hm' _ _)
  obtain ⟨b, hb⟩ := exists_detecting_set (w := fun y ↦ μ.real (f ⁻¹' {y}))
    (fun _ ↦ measureReal_nonneg) (fun y k ↦ (y k).1) (fun y k ↦ (y k).2)
  rw [weight_map hf, weight_map hf] at hb
  let β : Finset ℕ := T.filter fun n ↦ ∃ h : n ∈ T, b ⟨n, h⟩ = 1
  have hβ : ∀ x : X, x.val ∈ β ↔ b x = 1 := fun x ↦ by simp [β, x.property]
  have h1 := h β (Finset.filter_subset _ _)
  have h2 : {ω | ∃ k ∈ J, p k ω ≠ p' k ω} = {ω | ∃ k, (f ω k).1 ≠ (f ω k).2} := by
    ext ω
    exact ⟨fun ⟨k, hk, h⟩ ↦ ⟨⟨k, hk⟩, fun h' ↦ h (Subtype.ext_iff.mp h')⟩,
      fun ⟨k, h⟩ ↦ ⟨k.val, k.property, fun h' ↦ h (Subtype.ext h')⟩⟩
  have h3 : {ω | ∃ k, b (f ω k).1 ≠ b (f ω k).2} ⊆
      {ω | ∃ k ∈ J, ¬ (p k ω ∈ β ↔ p' k ω ∈ β)} := by
    rintro ω ⟨k, hk⟩
    refine ⟨k.val, k.property, fun h4 ↦ hk ?_⟩
    have h5 : ∀ a c : ZMod 2, (a = 1 ↔ c = 1) → a = c := by decide
    exact h5 _ _ ((hβ (f ω k).1).symm.trans (h4.trans (hβ (f ω k).2)))
  rw [h2]
  exact hb.trans (mul_le_mul_of_nonneg_left ((measureReal_mono h3).trans h1) zero_le_two)

open scoped Classical in
/-- If each of the events `H i` has measure at least `a`, then at least `t` of them occur with a
probability which is bounded below. -/
theorem measure_card_ge [IsProbabilityMeasure μ] {s : Finset ℕ} {H : ℕ → Set Ω}
    (hH : ∀ i ∈ s, MeasurableSet (H i)) {a : ℝ} (ha : ∀ i ∈ s, a ≤ μ.real (H i)) {t : ℕ} :
    s.card * a ≤ s.card * μ.real {ω | t ≤ (s.filter fun i ↦ ω ∈ H i).card} + t := by
  let f : Ω → {i // i ∈ s} → Prop := fun ω i ↦ ω ∈ H i.val
  have hf : ∀ y, MeasurableSet (f ⁻¹' {y}) := by
    refine measurableSet_pi fun i x ↦ ?_
    by_cases hx : x
    · convert hH i.val i.property using 1
      ext ω
      simp [f, hx]
    · convert (hH i.val i.property).compl using 1
      ext ω
      simp [f, hx]
  let w : ({i // i ∈ s} → Prop) → ℝ := fun y ↦ μ.real (f ⁻¹' {y})
  have hw : ∀ y, 0 ≤ w y := fun _ ↦ measureReal_nonneg
  have hw1 : ∑ y, w y = 1 := by
    have := weight_map (μ := μ) hf fun _ ↦ True
    simpa [weight, w] using this
  let c : ({i // i ∈ s} → Prop) → ℕ := fun y ↦ (Finset.univ.filter fun i ↦ y i).card
  have hc : ∀ ω, c (f ω) = (s.filter fun i ↦ ω ∈ H i).card := by
    intro ω
    have : (Finset.univ.filter fun i ↦ f ω i) = (s.filter fun i ↦ ω ∈ H i).subtype (· ∈ s) := by
      ext i
      simp [f, i.property]
    simp only [c]
    rw [this, Finset.card_subtype, Finset.filter_true_of_mem]
    exact fun i hi ↦ (Finset.mem_filter.mp hi).1
  have h1 : ∑ i : {i // i ∈ s}, μ.real (H i.val) = ∑ y, w y * c y := by
    have h2 : ∀ i : {i // i ∈ s}, μ.real (H i.val) = ∑ y, if y i then w y else 0 := fun i ↦
      (weight_map (μ := μ) hf fun y ↦ y i).symm
    rw [Finset.sum_congr rfl fun i _ ↦ h2 i, Finset.sum_comm]
    refine Finset.sum_congr rfl fun y _ ↦ ?_
    rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, mul_comm]
  have h2 : s.card * a ≤ ∑ i : {i // i ∈ s}, μ.real (H i.val) := by
    have := Finset.card_nsmul_le_sum Finset.univ (fun i : {i // i ∈ s} ↦ μ.real (H i.val)) a
      fun i _ ↦ ha i.val i.property
    simpa using this
  have h3 : μ.real {ω | t ≤ (s.filter fun i ↦ ω ∈ H i).card} = weight w fun y ↦ t ≤ c y := by
    rw [weight_map hf]
    simp only [hc]
  rw [h3]
  refine h2.trans (h1.trans_le ?_)
  have h4 : ∀ y, w y * c y ≤ s.card * (if t ≤ c y then w y else 0) + t * w y := by
    intro y
    have h5 : c y ≤ s.card := by
      have := Finset.card_filter_le (Finset.univ : Finset {i // i ∈ s}) fun i ↦ y i
      simpa [c] using this
    have h5' : (c y : ℝ) ≤ s.card := by exact_mod_cast h5
    split_ifs with h6
    · have := mul_le_mul_of_nonneg_left h5' (hw y)
      have := mul_nonneg (Nat.cast_nonneg (α := ℝ) t) (hw y)
      linarith
    · have h7 : (c y : ℝ) ≤ t := by exact_mod_cast (not_le.mp h6).le
      have := mul_le_mul_of_nonneg_left h7 (hw y)
      linarith
  refine (Finset.sum_le_sum fun y _ ↦ h4 y).trans ?_
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hw1, mul_one]
  refine le_of_eq ?_
  rw [weight]
  congr!

open scoped Classical in
/-- **A set which avoids a random point and meets a large random set.** If the random points `p k`,
for `k` in `J`, have at least `M` values with probability at least `a`, then some finite set
contains the random point `v` with probability at most `4 / m`, and one of the points `p k` with
probability almost `a`. -/
theorem exists_set_hitting [IsProbabilityMeasure μ] {J T : Finset ℕ} {p : ℕ → Ω → ℕ} {v : Ω → ℕ}
    (hp : ∀ k ω, k ∈ J → p k ω ∈ T) (hv : ∀ ω, v ω ∈ T) (hm : ∀ k n, MeasurableSet {ω | p k ω = n})
    (hvm : ∀ n, MeasurableSet {ω | v ω = n}) {m M : ℕ} (hm2 : 2 ≤ m) {a : ℝ}
    (ha : a ≤ μ.real {ω | M ≤ (J.image fun k ↦ p k ω).card}) :
    ∃ A : Finset ℕ, μ.real {ω | v ω ∈ A} ≤ 4 / m ∧
      a - 2 * (1 - 1 / m) ^ M ≤ μ.real {ω | ∃ k ∈ J, p k ω ∈ A} := by
  let X := {n // n ∈ T}
  let K := {k // k ∈ J}
  let f : Ω → Option K → X := fun ω k ↦
    k.elim ⟨v ω, hv ω⟩ fun k ↦ ⟨p k.val ω, hp _ _ k.property⟩
  have hf : ∀ y, MeasurableSet (f ⁻¹' {y}) := by
    refine measurableSet_pi fun k x ↦ ?_
    rcases k with _ | k
    · convert hvm x.val using 1
      ext ω
      exact Subtype.ext_iff
    · convert hm k.val x.val using 1
      ext ω
      exact Subtype.ext_iff
  let w : (Option K → X) → ℝ := fun y ↦ μ.real (f ⁻¹' {y})
  have hw1 : ∑ y, w y = 1 := by
    have := weight_map (μ := μ) hf fun _ ↦ True
    simpa [weight, w] using this
  let S : (Option K → X) → Finset X := fun y ↦ Finset.univ.image fun k ↦ y (some k)
  obtain ⟨A, hA1, hA2⟩ := exists_hitting_set (w := w) (fun _ ↦ measureReal_nonneg) hw1.le
    (fun y ↦ y none) S (Q := fun y ↦ M ≤ (S y).card) (fun _ h ↦ h) hm2
  rw [weight_map hf] at hA1 hA2
  let A' : Finset ℕ := T.filter fun n ↦ ∃ h : n ∈ T, (⟨n, h⟩ : X) ∈ A
  have hA' : ∀ x : X, x.val ∈ A' ↔ x ∈ A := fun x ↦ by simp [A', x.property]
  refine ⟨A', ?_, ?_⟩
  · refine le_of_eq_of_le (congrArg μ.real ?_) hA1
    ext ω
    exact hA' (f ω none)
  · have h1 : ∀ ω, (S (f ω)).card = (J.image fun k ↦ p k ω).card := by
      intro ω
      rw [← Finset.card_image_of_injective (S (f ω)) Subtype.val_injective]
      congr 1
      ext n
      simp [S, f, K]
    have h2 : {ω | M ≤ (J.image fun k ↦ p k ω).card} ⊆ {ω | ∃ k ∈ J, p k ω ∈ A'} ∪
        {ω | M ≤ (S (f ω)).card ∧ ∀ x ∈ S (f ω), x ∉ A} := by
      intro ω hω
      by_cases h3 : ∃ k ∈ J, p k ω ∈ A'
      · exact .inl h3
      · refine .inr ⟨(h1 ω).symm ▸ hω, fun x hx hxA ↦ h3 ?_⟩
        obtain ⟨k, -, rfl⟩ := Finset.mem_image.mp hx
        exact ⟨k.val, k.property, (hA' _).mpr hxA⟩
    have h3 := (measureReal_mono (μ := μ) h2).trans (measureReal_union_le _ _)
    linarith

end TopologyByExample.RandomAutomorphisms
