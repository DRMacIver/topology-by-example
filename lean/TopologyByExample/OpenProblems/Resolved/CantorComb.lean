/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Group.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
import Mathlib.Tactic
import Mathlib.Topology.Instances.Nat
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The Cantor comb

At the left end point `u` of every gap of the Cantor set we attach to the unit interval infinitely
many segments, whose lengths tend to `0` and which project to the gap: the `n`-th one has slope
`n`. In the middle gap it consists of the points `(1/3 + t, n t)` with `4 (n t)² ≤ t`, and the
others are obtained with the two similarities `(x, y) ↦ ((x + c) / 3, y / 3)`, `c = 0, 2`, which
generate the Cantor set. The resulting plane set is compact, it is mapped into itself
by the two similarities, and the first coordinate is finite-to-one on it.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.FiniteToOneHomogeneous

/-- The points of the segments attached in the middle gap. -/
@[expose] public def Base (x y : ℝ) : Prop :=
  1 / 3 < x ∧ 4 * y ^ 2 ≤ x - 1 / 3 ∧ ∃ n : ℕ, 1 ≤ n ∧ y = n * (x - 1 / 3)

/-- The points of the attached segments, without the points in which they are attached. -/
public inductive Off : ℝ → ℝ → Prop
  /-- The segments in the middle gap. -/
  | base {x y : ℝ} : Base x y → Off x y
  /-- The segments in the left third. -/
  | left {x y : ℝ} : Off x y → Off (x / 3) (y / 3)
  /-- The segments in the right third. -/
  | right {x y : ℝ} : Off x y → Off ((x + 2) / 3) (y / 3)

/-- The Cantor comb. -/
@[expose] public def comb : Set (ℝ × ℝ) := {p | (p.2 = 0 ∧ p.1 ∈ Icc (0 : ℝ) 1) ∨ Off p.1 p.2}

public theorem Base.bounds {x y : ℝ} (h : Base x y) : x < 2 / 3 ∧ 0 < y ∧ y ≤ 1 := by
  obtain ⟨h1, h2, n, hn, h3⟩ := h
  have h4 : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have h5 : x - 1 / 3 ≤ y := by nlinarith
  have h6 : x - 1 / 3 ≤ 1 / 4 := by nlinarith
  exact ⟨by linarith, by linarith, by nlinarith⟩

public theorem Off.bounds {x y : ℝ} (h : Off x y) : 0 < x ∧ x < 1 ∧ 0 < y ∧ y ≤ 1 := by
  induction h with
  | base h => exact ⟨by linarith [h.1], by linarith [h.bounds.1], h.bounds.2⟩
  | left _ ih => exact ⟨by linarith, by linarith, by linarith, by linarith⟩
  | right _ ih => exact ⟨by linarith, by linarith, by linarith, by linarith⟩

public theorem Off.cases {x y : ℝ} (h : Off x y) :
    (x < 1 / 3 ∧ Off (3 * x) (3 * y)) ∨ Base x y ∨ (2 / 3 < x ∧ Off (3 * x - 2) (3 * y)) := by
  cases h with
  | base h => exact Or.inr (Or.inl h)
  | @left x y h =>
    refine Or.inl ⟨by linarith [h.bounds.2.1], ?_⟩
    rwa [show 3 * (x / 3) = x by ring, show 3 * (y / 3) = y by ring]
  | @right x y h =>
    refine Or.inr (Or.inr ⟨by linarith [h.bounds.1], ?_⟩)
    rwa [show 3 * ((x + 2) / 3) - 2 = x by ring, show 3 * (y / 3) = y by ring]

/-! ### Membership -/

public theorem comb_bounds {p : ℝ × ℝ} (h : p ∈ comb) :
    p.1 ∈ Icc (0 : ℝ) 1 ∧ p.2 ∈ Icc (0 : ℝ) 1 := by
  rcases h with ⟨h1, h2⟩ | h
  · exact ⟨h2, by rw [h1]; simp⟩
  · obtain ⟨h1, h2, h3, h4⟩ := h.bounds
    exact ⟨⟨h1.le, h2.le⟩, h3.le, h4⟩

public theorem axis_mem {x : ℝ} (h : x ∈ Icc (0 : ℝ) 1) : ((x, 0) : ℝ × ℝ) ∈ comb :=
  Or.inl ⟨rfl, h⟩

public theorem left_mem {x y : ℝ} (h : ((x, y) : ℝ × ℝ) ∈ comb) :
    ((x / 3, y / 3) : ℝ × ℝ) ∈ comb := by
  rcases h with ⟨h1, h2⟩ | h
  · exact Or.inl ⟨by simpa using h1, by constructor <;> linarith [h2.1, h2.2]⟩
  · exact Or.inr h.left

public theorem right_mem {x y : ℝ} (h : ((x, y) : ℝ × ℝ) ∈ comb) :
    (((x + 2) / 3, y / 3) : ℝ × ℝ) ∈ comb := by
  rcases h with ⟨h1, h2⟩ | h
  · exact Or.inl ⟨by simpa using h1, by constructor <;> linarith [h2.1, h2.2]⟩
  · exact Or.inr h.right

public theorem mem_of_left {x y : ℝ} (h : ((x, y) : ℝ × ℝ) ∈ comb) (hx : x ≤ 1 / 3) :
    ((3 * x, 3 * y) : ℝ × ℝ) ∈ comb := by
  rcases h with ⟨h1, h2⟩ | h
  · exact Or.inl ⟨by simpa using h1, by constructor <;> linarith [h2.1]⟩
  · rcases h.cases with h | h | h
    · exact Or.inr h.2
    · linarith [h.1]
    · linarith [h.1]

public theorem mem_of_right {x y : ℝ} (h : ((x, y) : ℝ × ℝ) ∈ comb) (hx : 2 / 3 ≤ x) :
    ((3 * x - 2, 3 * y) : ℝ × ℝ) ∈ comb := by
  rcases h with ⟨h1, h2⟩ | h
  · exact Or.inl ⟨by simpa using h1, by constructor <;> linarith [h2.2]⟩
  · rcases h.cases with h | h | h
    · linarith [h.1]
    · linarith [h.bounds.1]
    · exact Or.inr h.2

public theorem eq_zero_of_third {x y : ℝ} (h : ((x, y) : ℝ × ℝ) ∈ comb)
    (hx : x = 1 / 3 ∨ x = 2 / 3) : y = 0 := by
  rcases h with ⟨h1, h2⟩ | h
  · exact h1
  · dsimp only at h
    rcases h.cases with h | h | h
    · rcases hx with hx | hx <;> linarith [h.1]
    · rcases hx with hx | hx <;> linarith [h.1, h.bounds.1]
    · rcases hx with hx | hx <;> linarith [h.1]

private theorem finite_off (x : ℝ) : {y | Off x y}.Finite := by
  rcases Set.eq_empty_or_nonempty {y | Off x y} with h | ⟨y, hy⟩
  · rw [h]; exact finite_empty
  have hy : Off x y := hy
  induction hy with
  | @base x y h =>
    have ht : 0 < x - 1 / 3 := sub_pos.2 h.1
    refine ((Set.finite_Iic ⌊1 / (4 * (x - 1 / 3))⌋₊).image
      fun n : ℕ ↦ (n : ℝ) * (x - 1 / 3)).subset fun z hz ↦ ?_
    have hz : Off x z := hz
    rcases hz.cases with h' | h' | h'
    · linarith [h.1, h'.1]
    · obtain ⟨-, h2, n, -, hn⟩ := h'
      refine ⟨n, Nat.le_floor ?_, hn.symm⟩
      rw [le_div_iff₀ (by positivity)]
      rw [hn] at h2
      have h4 : (n : ℝ) ≤ n ^ 2 := by exact_mod_cast Nat.le_self_pow two_ne_zero n
      have h3 : (4 * (n : ℝ) ^ 2 * (x - 1 / 3)) * (x - 1 / 3) ≤ 1 * (x - 1 / 3) := by linarith
      have := le_of_mul_le_mul_right h3 ht
      nlinarith
    · linarith [h.bounds.1, h'.1]
  | @left x y h ih =>
    refine ((ih h).image fun z ↦ z / 3).subset fun z hz ↦ ⟨3 * z, ?_, by ring⟩
    have hz : Off (x / 3) z := hz
    rcases hz.cases with h' | h' | h'
    · have := h'.2
      rwa [show 3 * (x / 3) = x by ring] at this
    · linarith [h.bounds.2.1, h'.1]
    · linarith [h.bounds.2.1, h'.1]
  | @right x y h ih =>
    refine ((ih h).image fun z ↦ z / 3).subset fun z hz ↦ ⟨3 * z, ?_, by ring⟩
    have hz : Off ((x + 2) / 3) z := hz
    rcases hz.cases with h' | h' | h'
    · linarith [h.bounds.1, h'.1]
    · linarith [h.bounds.1, h'.bounds.1]
    · have := h'.2
      rwa [show 3 * ((x + 2) / 3) - 2 = x by ring] at this

/-- The first coordinate is finite-to-one on the comb. -/
public theorem finite_fiber (x : ℝ) : {p : comb | p.val.1 = x}.Finite := by
  refine Set.Finite.of_finite_image (f := fun p : comb ↦ p.val.2)
    (((finite_off x).insert 0).subset ?_) ?_
  · rintro _ ⟨⟨⟨x', y⟩, hp⟩, rfl, rfl⟩
    rcases hp with ⟨h, -⟩ | h
    · exact Or.inl h
    · exact Or.inr h
  · rintro ⟨⟨a, b⟩, hp⟩ rfl ⟨⟨a', b'⟩, hq⟩ h h'
    exact Subtype.ext (Prod.ext (Eq.symm h) h')

/-! ### Compactness -/

private theorem closure_off (k : ℕ) (x y : ℝ) (h : (x, y) ∈ closure {p : ℝ × ℝ | Off p.1 p.2})
    (hy : (1 / 3 : ℝ) ^ k < y) : Off x y := by
  induction k generalizing x y with
  | zero =>
    have : (x, y) ∈ {p : ℝ × ℝ | p.2 ≤ 1} :=
      closure_minimal (t := {p : ℝ × ℝ | p.2 ≤ 1}) (fun p hp ↦ (Off.bounds hp).2.2.2)
        (isClosed_le continuous_snd continuous_const) h
    have : y ≤ 1 := this
    simp only [pow_zero] at hy
    linarith
  | succ k ih =>
    have h3 : (1 / 3 : ℝ) ^ k < 3 * y := by rw [pow_succ] at hy; linarith
    have hy0 : 0 < y := lt_trans (by positivity) hy
    have hsub : {p : ℝ × ℝ | Off p.1 p.2} ⊆
        ({p : ℝ × ℝ | Off (3 * p.1) (3 * p.2)} ∪ {p : ℝ × ℝ | Base p.1 p.2}) ∪
          {p : ℝ × ℝ | Off (3 * p.1 - 2) (3 * p.2)} := by
      intro p hp
      have hp : Off p.1 p.2 := hp
      rcases hp.cases with h | h | h
      · exact Or.inl (Or.inl h.2)
      · exact Or.inl (Or.inr h)
      · exact Or.inr h.2
    have h1 := closure_mono hsub h
    rw [closure_union, closure_union] at h1
    rcases h1 with (h1 | h1) | h1
    · have hc : Continuous fun p : ℝ × ℝ ↦ ((3 * p.1, 3 * p.2) : ℝ × ℝ) := by fun_prop
      have h4 := ih _ _ (hc.closure_preimage_subset {p : ℝ × ℝ | Off p.1 p.2} h1) h3
      have := h4.left
      rwa [show 3 * x / 3 = x by ring, show 3 * y / 3 = y by ring] at this
    · have h4 : 1 / 3 ≤ x ∧ 4 * y ^ 2 ≤ x - 1 / 3 := by
        have hcl : IsClosed {p : ℝ × ℝ | 1 / 3 ≤ p.1 ∧ 4 * p.2 ^ 2 ≤ p.1 - 1 / 3} :=
          (isClosed_le continuous_const continuous_fst).inter
            (isClosed_le (f := fun p : ℝ × ℝ ↦ 4 * p.2 ^ 2) (g := fun p : ℝ × ℝ ↦ p.1 - 1 / 3)
              (by fun_prop) (by fun_prop))
        exact closure_minimal (fun p hp ↦ by
          have hp : Base p.1 p.2 := hp
          exact ⟨hp.1.le, hp.2.1⟩) hcl h1
      have ht : 0 < x - 1 / 3 := lt_of_lt_of_le (by positivity) h4.2
      have hc : ContinuousAt (fun p : ℝ × ℝ ↦ p.2 / (p.1 - 1 / 3)) (x, y) :=
        ContinuousAt.div (by fun_prop) (by fun_prop) ht.ne'
      have h5 := mem_closure_image hc h1
      have h6 : closure ((fun p : ℝ × ℝ ↦ p.2 / (p.1 - 1 / 3)) '' {p : ℝ × ℝ | Base p.1 p.2}) ⊆
          (fun n : ℕ ↦ (n : ℝ)) '' Ici 1 := by
        refine closure_minimal ?_
          (Nat.isClosedEmbedding_coe_real.isClosedMap _ (isClosed_discrete _))
        rintro _ ⟨p, ⟨h, -, n, hn, hp⟩, rfl⟩
        refine ⟨n, hn, ?_⟩
        dsimp only
        rw [hp, mul_div_cancel_right₀ _ (sub_pos.2 h).ne']
      obtain ⟨n, hn, h7⟩ := h6 h5
      exact .base ⟨by linarith, h4.2, n, hn, by
        have h7 : (n : ℝ) = y / (x - 1 / 3) := h7
        rw [h7, div_mul_cancel₀ _ ht.ne']⟩
    · have hc : Continuous fun p : ℝ × ℝ ↦ ((3 * p.1 - 2, 3 * p.2) : ℝ × ℝ) := by fun_prop
      have h4 := ih _ _ (hc.closure_preimage_subset {p : ℝ × ℝ | Off p.1 p.2} h1) h3
      have := h4.right
      rwa [show (3 * x - 2 + 2) / 3 = x by ring, show 3 * y / 3 = y by ring] at this

public theorem isCompact_comb : IsCompact comb := by
  have hcl : IsClosed comb := by
    refine isClosed_of_closure_subset fun p hp ↦ ?_
    have h1 : comb = {p : ℝ × ℝ | p.2 = 0 ∧ p.1 ∈ Icc (0 : ℝ) 1} ∪ {p : ℝ × ℝ | Off p.1 p.2} := rfl
    have hc : IsClosed {p : ℝ × ℝ | p.2 = 0 ∧ p.1 ∈ Icc (0 : ℝ) 1} :=
      (isClosed_eq continuous_snd continuous_const).inter (isClosed_Icc.preimage continuous_fst)
    rw [h1, closure_union, hc.closure_eq] at hp
    rcases hp with hp | hp
    · exact Or.inl hp
    · have h2 : p.1 ∈ Icc (0 : ℝ) 1 ∧ 0 ≤ p.2 := by
        have : IsClosed {p : ℝ × ℝ | p.1 ∈ Icc (0 : ℝ) 1 ∧ 0 ≤ p.2} :=
          (isClosed_Icc.preimage continuous_fst).inter (isClosed_le continuous_const continuous_snd)
        refine closure_minimal (fun p hp ↦ ?_) this hp
        have hp : Off p.1 p.2 := hp
        exact ⟨⟨hp.bounds.1.le, hp.bounds.2.1.le⟩, hp.bounds.2.2.1.le⟩
      rcases h2.2.eq_or_lt with h | h
      · exact Or.inl ⟨h.symm, h2.1⟩
      · obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one h (by norm_num : (1 / 3 : ℝ) < 1)
        exact Or.inr (closure_off k _ _ hp hk)
  exact (isCompact_Icc.prod isCompact_Icc).of_isClosed_subset hcl fun p hp ↦ comb_bounds hp

end TopologyByExample.OpenProblems.Resolved.FiniteToOneHomogeneous
