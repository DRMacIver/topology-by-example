/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Ring

/-!
# Coherent scales on countable ordinals

Number the predecessors of each countable ordinal injectively.
For i below α, choose the least numbered j in the interval [i,α).
Record the largest number encountered on repeating this step with
j as the new upper bound, stopping when j equals i. The resulting
functions agree modulo finite sets on shared initial segments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.IndependentProjection.Bands

private theorem numbering (a : OmegaOne) : ∃ c : OmegaOne → ℕ, InjOn c (Iio a) := by
  have := (OmegaOne.countable_Iio a).to_subtype
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat (Iio a)
  refine ⟨fun i ↦ if h : i < a then f ⟨i, h⟩ else 0, ?_⟩
  intro i hi j hj h
  change i < a at hi
  change j < a at hj
  simp only [dite_eq_left hi, dite_eq_left hj] at h
  exact congrArg Subtype.val (hf h)

private def num (a : OmegaOne) := (numbering a).choose

private theorem finite_num (a : OmegaOne) (n : ℕ) : {j | j < a ∧ num a j ≤ n}.Finite := by
  apply Set.Finite.of_finite_image (f := num a)
  · exact (finite_Iic n).subset (image_subset_iff.mpr fun _ h ↦ h.2)
  exact (numbering a).choose_spec.mono (fun _ h ↦ h.1)

private theorem choice {a i : OmegaOne} (hi : i < a) :
    ∃ j, j < a ∧ i ≤ j ∧ ∀ b, b < a → i ≤ b → num a j ≤ num a b := by
  classical
  let p (n : ℕ) := ∃ j, j < a ∧ i ≤ j ∧ num a j = n
  have h : ∃ n, p n := ⟨_, i, hi, le_rfl, rfl⟩
  obtain ⟨j, hj, hi, he⟩ := Nat.find_spec h
  exact ⟨j, hj, hi, fun b hb hl ↦ he.le.trans (Nat.find_min' h ⟨b, hb, hl, rfl⟩)⟩

/-- Descend along the strict order on the countable ordinals. -/
local instance : WellFoundedRelation OmegaOne := ⟨(· < ·), wellFounded_lt⟩

/-- The largest number read on descending to a specified predecessor. -/
def rank (a i : OmegaOne) : ℕ :=
  if h : i < a then
    let j := (choice h).choose
    max (num a j) (rank j i)
  else 0
termination_by a
decreasing_by exact (choice h).choose_spec.1

private theorem step {a i : OmegaOne} (hi : i < a) :
    ∃ j, j < a ∧ i ≤ j ∧ (∀ b, b < a → i ≤ b → num a j ≤ num a b) ∧
      rank a i = max (num a j) (rank j i) := by
  obtain ⟨h₁, h₂, h₃⟩ := (choice hi).choose_spec
  exact ⟨_, h₁, h₂, h₃, by rw [rank, dite_eq_left hi]⟩

theorem finite_rank (a : OmegaOne) (n : ℕ) : {i | i < a ∧ rank a i ≤ n}.Finite := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    have hf := (finite_num a n).biUnion (t := fun j ↦ insert j {i | i < j ∧ rank j i ≤ n})
      fun j hj ↦ (ih j hj.1).insert j
    apply hf.subset
    rintro i ⟨hi, he⟩
    obtain ⟨j, hj, hij, _, h⟩ := step hi
    rw [h, max_le_iff] at he
    exact mem_iUnion₂.mpr ⟨j, ⟨hj, he.1⟩, hij.eq_or_lt.imp_right fun h ↦ ⟨h, he.2⟩⟩

private theorem agree {a b : OmegaOne} (h : b < a) :
    {i | i < b ∧ rank a i ≠ rank b i}.Finite := by
  induction a using WellFoundedLT.induction generalizing b with
  | ind a ih =>
    let n := num a b
    have hf (j : OmegaOne) (hj : j < a) :
        {i | i < j ∧ i < b ∧ rank j i ≠ rank b i}.Finite := by
      rcases lt_trichotomy j b with h' | h' | h'
      · exact (ih b h h').subset fun i hi ↦ ⟨hi.1, Ne.symm hi.2.2⟩
      · subst j
        simp
      exact (ih j hj h').subset fun _ hi ↦ hi.2
    have hfin := (finite_num a n).biUnion
      (t := fun j ↦ {i | i < j ∧ i < b ∧ rank j i ≠ rank b i}) fun j hj ↦ hf j hj.1
    apply ((finite_rank b n).union ((finite_num a n).union hfin)).subset
    rintro i ⟨hi, hn⟩
    obtain ⟨j, hj, hij, ht, he⟩ := step (hi.trans h)
    have hnum : num a j ≤ n := ht b h hi.le
    rcases hij.eq_or_lt with h' | h'
    · subst j
      exact .inr (.inl ⟨hj, hnum⟩)
    by_cases hlt : rank b i ≤ n
    · exact .inl ⟨hi, hlt⟩
    refine .inr (.inr (mem_iUnion₂.mpr ⟨j, ⟨hj, hnum⟩, h', hi, fun eq ↦ hn ?_⟩))
    rw [he, eq, max_eq_right (hnum.trans (le_of_not_ge hlt))]

theorem coherent (a b : OmegaOne) :
    {i | i < a ∧ i < b ∧ rank a i ≠ rank b i}.Finite := by
  rcases lt_trichotomy a b with h | h | h
  · exact (agree h).subset fun i hi ↦ ⟨hi.1, Ne.symm hi.2.2⟩
  · subst b
    simp
  exact (agree h).subset fun _ hi ↦ hi.2

/-- Simultaneously realise countably many lower bounds on a single scale. -/
theorem large_rank (D : ℕ → Set OmegaOne) (hD : ∀ n, (D n).Infinite) (N : ℕ → ℕ) :
    ∃ c : OmegaOne, ∃ f : ℕ → OmegaOne, ∀ n, f n ∈ D n ∧ f n < c ∧ N n < rank c (f n) := by
  let g (n : ℕ) := (Subtype.val : D n → OmegaOne) ∘ (hD n).natEmbedding (D n)
  have hg (n : ℕ) : Function.Injective (g n) :=
    Subtype.val_injective.comp ((hD n).natEmbedding (D n)).injective
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_iUnion fun n ↦ countable_range (g n))
  obtain ⟨c, hc⟩ := exists_gt b
  have hex (n : ℕ) : ∃ i ∈ D n, i < c ∧ N n < rank c i := by
    obtain ⟨i, ⟨k, rfl⟩, hi⟩ := not_subset.mp (show ¬ range (g n) ⊆
      {i | i < c ∧ rank c i ≤ N n} from fun h ↦
        infinite_range_of_injective (hg n) ((finite_rank c (N n)).subset h))
    have hlt : g n k < c := (hb (mem_iUnion.mpr ⟨n, mem_range_self k⟩)).trans_lt hc
    exact ⟨_, ((hD n).natEmbedding (D n) k).prop, hlt, lt_of_not_ge fun h ↦ hi ⟨hlt, h⟩⟩
  choose f hf using hex
  exact ⟨c, f, hf⟩

open Filter

/-- A sequence decreasing to zero used for choosing bands. -/
def width (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

theorem width_pos (n : ℕ) : 0 < width n := by unfold width; positivity

theorem width_small {d : ℝ} (hd : 0 < d) : ∀ᶠ n in atTop, width n < d := by
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hd
  filter_upwards [eventually_ge_atTop m] with n hn
  exact lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity)
    (add_le_add_left (Nat.cast_le.mpr hn) 1)) hm

/-- Points on uncountably many indices with arbitrarily small positive heights
give a sequence whose heights approach zero, but whose heights multiplied
by their ranks tend to infinity. -/
theorem diagonal_height {X : Type} (H : OmegaOne → X → ℝ) (P : OmegaOne → X → Prop)
    (ha : ∀ d > 0, ¬ {i | ∃ x, P i x ∧ 0 < H i x ∧ H i x < d}.Countable) :
    ∃ c, ∃ f : ℕ → OmegaOne, ∃ x : ℕ → X, (∀ n, P (f n) (x n)) ∧
      ∀ d > 0, ∀ G : Set OmegaOne, G.Finite → ∀ᶠ n in atTop,
        f n < c ∧ f n ∉ G ∧ H (f n) (x n) < d ∧ 1 < (rank c (f n) : ℝ) * H (f n) (x n) * d := by
  let D (n m : ℕ) := {i | ∃ x, P i x ∧ width m < H i x ∧ H i x < width n}
  have hD (n : ℕ) : ∃ m, (D n m).Infinite := by
    by_contra! h
    apply ha _ (width_pos n)
    refine (countable_iUnion fun m ↦ (h m).countable).mono ?_
    rintro i ⟨x, hx, hpos, hlt⟩
    obtain ⟨m, hm⟩ := (width_small hpos).exists
    exact mem_iUnion.mpr ⟨m, x, hx, hm, hlt⟩
  choose m hm using hD
  obtain ⟨c, f, hf⟩ := large_rank (fun n ↦ D n (m n)) hm (fun n ↦ (n + 1) * (m n + 1))
  choose x hx hl hu using (show ∀ n, ∃ x, P (f n) x ∧
    width (m n) < H (f n) x ∧ H (f n) x < width n from fun n ↦ (hf n).1)
  refine ⟨c, f, x, hx, fun d hd G hG ↦ ?_⟩
  obtain ⟨k, hk⟩ := (hG.image (rank c)).bddAbove
  filter_upwards [eventually_ge_atTop k, width_small hd] with n hn hn'
  have hr : (n + 1) * (m n + 1) < rank c (f n) := (hf n).2.2
  refine ⟨(hf n).2.1, ?_, (hu n).trans hn', ?_⟩
  · intro h
    have h' : rank c (f n) ≤ k := hk (mem_image_of_mem _ h)
    exact hr.not_ge (h'.trans (hn.trans ((Nat.le_succ n).trans (Nat.le_mul_of_pos_right _
      (Nat.succ_pos _)))))
  have h1 : 1 < d * (n + 1 : ℝ) := (div_lt_iff₀ (by positivity)).mp hn'
  have h2 : 1 < H (f n) (x n) * ((m n : ℝ) + 1) := (div_lt_iff₀ (by positivity)).mp (hl n)
  have h3 : (n + 1 : ℝ) * ((m n : ℝ) + 1) ≤ rank c (f n) := by exact_mod_cast hr.le
  calc
    1 < (d * (n + 1 : ℝ)) * (H (f n) (x n) * ((m n : ℝ) + 1)) :=
      one_lt_mul_of_lt_of_le h1 h2.le
    _ = ((n + 1 : ℝ) * ((m n : ℝ) + 1)) * H (f n) (x n) * d := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right h3 ((width_pos _).trans (hl n)).le) hd.le

end TopologyByExample.IndependentProjection.Bands
