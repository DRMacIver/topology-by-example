/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargeFew
public import TopologyByExample.OpenProblems.Resolved.LargeGuess
public import Mathlib.Logic.Function.DependsOn
public import Mathlib.Topology.UnitInterval

/-!
# Ladder families of functions

Let Ω be a well-ordered set and consider the points x of the cube [0, 1]^Ω. A ladder family consists
of the coordinates x(α) and of functions g(α) for α in Ω, where either g(α) = 0 or g(α) is given by
a strictly increasing cofinal sequence ηₙ in the set of elements below α and by functions fₙ on the
cube with values in [0, 1] and pairwise disjoint supports, which are uniformly continuous with
respect to the members of the family with index below some β < α: on the support of fₙ the function
g(α) is the product of fₙ and one of x(ηₙ) and 1 - x(ηₙ), for n in some set M, and g(α) = 0 at the
points at which all these fₙ vanish.

Let B be a set of indices which contains the elements below β and only finitely many of the ηₙ. By a
change of the coordinates outside B one can move every point to a point at which g(α) is uniformly
continuous with respect to the members of the family with index in B, along a segment on which g(α)
moves slowly.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set unitInterval

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {Ω : Type}

/-- The members of the family: the coordinates and the functions g(α). -/
def Fam (g : Ω → (Ω → I) → ℝ) (i : Ω × Bool) (x : Ω → I) : ℝ := bif i.2 then x i.1 else g i.1 x

/-- Two points are close with respect to finitely many members of the family. -/
def Close (g : Ω → (Ω → I) → ℝ) (H : Finset (Ω × Bool)) (ε : ℝ) (x y : Ω → I) : Prop :=
  ∀ i ∈ H, |Fam g i x - Fam g i y| < ε

/-- The indices of finitely many members belong to a given set. -/
def Within (B : Set Ω) (H : Finset (Ω × Bool)) : Prop := ∀ i ∈ H, i.1 ∈ B

/-- Uniform continuity with respect to the members with index in B. -/
def UCont (g : Ω → (Ω → I) → ℝ) (B : Set Ω) (f : (Ω → I) → ℝ) : Prop :=
  ∀ ε > 0, ∃ H, Within B H ∧ ∃ δ > 0, ∀ x y, Close g H δ x y → |f x - f y| < ε

/-- The members with index in B depend only on the coordinates with index in B. -/
def Dep (g : Ω → (Ω → I) → ℝ) (B : Set Ω) : Prop := ∀ i : Ω × Bool, i.1 ∈ B → DependsOn (Fam g i) B

variable {g : Ω → (Ω → I) → ℝ} {B : Set Ω}

theorem Close.mono {H H' : Finset (Ω × Bool)} {ε ε' : ℝ} {x y : Ω → I} (h : Close g H ε x y)
    (hH : H' ⊆ H) (hε : ε ≤ ε') : Close g H' ε' x y := fun i hi => (h i (hH hi)).trans_le hε

theorem Within.mono {B' : Set Ω} {H : Finset (Ω × Bool)} (h : Within B H) (hB : B ⊆ B') :
    Within B' H := fun i hi => hB (h i hi)

theorem Within.union [DecidableEq Ω] {H H' : Finset (Ω × Bool)} (h : Within B H)
    (h' : Within B H') : Within B (H ∪ H') := fun i hi =>
  (Finset.mem_union.mp hi).elim (h i) (h' i)

theorem UCont.mono {B' : Set Ω} {f : (Ω → I) → ℝ} (h : UCont g B f) (hB : B ⊆ B') :
    UCont g B' f := fun ε hε =>
  let ⟨H, h1, h2⟩ := h ε hε
  ⟨H, h1.mono hB, h2⟩

theorem uCont_const (c : ℝ) : UCont g B fun _ => c := fun ε hε =>
  ⟨∅, fun _ h => absurd h (Finset.notMem_empty _), 1, one_pos, fun _ _ _ => by simpa using hε⟩

theorem uCont_fam {i : Ω × Bool} (hi : i.1 ∈ B) : UCont g B (Fam g i) := fun ε hε =>
  ⟨{i}, fun j hj => by rwa [Finset.mem_singleton.mp hj], ε, hε, fun x y h =>
    h i (Finset.mem_singleton_self i)⟩

theorem UCont.add {f f' : (Ω → I) → ℝ} (h : UCont g B f) (h' : UCont g B f') :
    UCont g B fun x => f x + f' x := by
  classical
  intro ε hε
  obtain ⟨H, h1, δ, hδ, h2⟩ := h (ε / 2) (half_pos hε)
  obtain ⟨H', h1', δ', hδ', h2'⟩ := h' (ε / 2) (half_pos hε)
  refine ⟨H ∪ H', h1.union h1', min δ δ', lt_min hδ hδ', fun x y hxy => ?_⟩
  have h3 := h2 x y (hxy.mono Finset.subset_union_left (min_le_left _ _))
  have h4 := h2' x y (hxy.mono Finset.subset_union_right (min_le_right _ _))
  rw [abs_lt] at h3 h4 ⊢
  constructor <;> linarith [h3.1, h3.2, h4.1, h4.2]

theorem UCont.mul {f f' : (Ω → I) → ℝ} (h : UCont g B f) (h' : UCont g B f')
    (hf : ∀ x, |f x| ≤ 1) (hf' : ∀ x, |f' x| ≤ 1) : UCont g B fun x => f x * f' x := by
  classical
  intro ε hε
  obtain ⟨H, h1, δ, hδ, h2⟩ := h (ε / 2) (half_pos hε)
  obtain ⟨H', h1', δ', hδ', h2'⟩ := h' (ε / 2) (half_pos hε)
  refine ⟨H ∪ H', h1.union h1', min δ δ', lt_min hδ hδ', fun x y hxy => ?_⟩
  have h3 := h2 x y (hxy.mono Finset.subset_union_left (min_le_left _ _))
  have h4 := h2' x y (hxy.mono Finset.subset_union_right (min_le_right _ _))
  have h5 : f x * f' x - f y * f' y = f x * (f' x - f' y) + (f x - f y) * f' y := by ring
  rw [h5]
  refine (abs_add_le _ _).trans_lt ?_
  rw [abs_mul, abs_mul]
  have h6 := mul_le_mul_of_nonneg_right (hf x) (abs_nonneg (f' x - f' y))
  have h7 := mul_le_mul_of_nonneg_left (hf' y) (abs_nonneg (f x - f y))
  linarith

theorem uCont_sum {ι : Type} (s : Finset ι) {f : ι → (Ω → I) → ℝ}
    (h : ∀ i ∈ s, UCont g B (f i)) : UCont g B fun x => ∑ i ∈ s, f i x := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using uCont_const (g := g) (B := B) 0
  | insert a s ha ih =>
    simp only [Finset.sum_insert ha]
    exact (h a (Finset.mem_insert_self a s)).add
      (ih fun i hi => h i (Finset.mem_insert_of_mem hi))

theorem uCont_dir (b : Bool) {α : Ω} (hα : α ∈ B) : UCont g B fun x => dir b (x α) := by
  intro ε hε
  obtain ⟨H, h1, δ, hδ, h2⟩ := uCont_fam (g := g) (i := (α, true)) hα ε hε
  refine ⟨H, h1, δ, hδ, fun x y hxy => ?_⟩
  have h3 := h2 x y hxy
  change |(x α : ℝ) - y α| < ε at h3
  cases b
  · change |1 - (x α : ℝ) - (1 - y α)| < ε
    rwa [sub_sub_sub_cancel_left, abs_sub_comm]
  · exact h3

theorem abs_dir_le (b : Bool) (t : I) : |dir b t| ≤ 1 := by
  rw [abs_of_nonneg (dir_nonneg t.property.1 t.property.2)]
  exact dir_le_one t.property.1 t.property.2

theorem abs_dir_sub (b : Bool) (s t : ℝ) : |dir b s - dir b t| = |s - t| := by
  cases b
  · change |1 - s - (1 - t)| = _
    rw [sub_sub_sub_cancel_left, abs_sub_comm]
  · rfl

/-- A point at which the direction vanishes. -/
def dirZero (b : Bool) : I := bif b then 0 else 1

theorem dir_dirZero (b : Bool) : dir b (dirZero b) = 0 := by
  cases b
  · change 1 - ((1 : I) : ℝ) = 0
    simp
  · change ((0 : I) : ℝ) = 0
    simp

/-- A change of the coordinates outside B after which g(α) and the coordinate α are uniformly
continuous with respect to the members with index in B, along a path on which they move slowly. -/
structure Retr (g : Ω → (Ω → I) → ℝ) (B : Set Ω) (α : Ω) (r : (Ω → I) → Ω → I) : Prop where
  eq : ∀ x, ∀ b ∈ B, r x b = x b
  ucont : UCont g B fun x => g α (r x)
  coord : ∃ c, ∀ x, r x α = c
  path : ∀ x, ∃ p : I → Ω → I, p 0 = x ∧ p 1 = r x ∧ (∀ t, ∀ b ∈ B, p t b = x b) ∧
    ∀ t s, |(p t α : ℝ) - p s α| ≤ |(t : ℝ) - s| ∧ |g α (p t) - g α (p s)| ≤ |(t : ℝ) - s|

/-- The segment between two points of the cube. -/
theorem exists_segment (x y : Ω → I) : ∃ p : I → Ω → I, p 0 = x ∧ p 1 = y ∧
    (∀ t b, x b = y b → p t b = x b) ∧
    ∀ t s b, |(p t b : ℝ) - p s b| ≤ |(t : ℝ) - s| := by
  have h (t : I) (b : Ω) : (1 - (t : ℝ)) * x b + t * y b ∈ I := by
    have h1 := t.property
    have h2 := (x b).property
    have h3 := (y b).property
    constructor
    · exact add_nonneg (mul_nonneg (sub_nonneg.mpr h1.2) h2.1) (mul_nonneg h1.1 h3.1)
    · nlinarith [h1.1, h1.2, h2.2, h3.2]
  refine ⟨fun t b => ⟨_, h t b⟩, ?_, ?_, fun t b hb => ?_, fun t s b => ?_⟩
  · funext b
    exact Subtype.ext (by simp)
  · funext b
    exact Subtype.ext (by simp)
  · refine Subtype.ext ?_
    change (1 - (t : ℝ)) * x b + t * y b = x b
    rw [← hb]
    ring
  · change |(1 - (t : ℝ)) * x b + t * y b - ((1 - (s : ℝ)) * x b + s * y b)| ≤ _
    rw [show (1 - (t : ℝ)) * x b + t * y b - ((1 - (s : ℝ)) * x b + s * y b) =
      (t - s) * (y b - x b) by ring, abs_mul]
    refine mul_le_of_le_one_right (abs_nonneg _) ?_
    have h2 := (x b).property
    have h3 := (y b).property
    rw [abs_le]
    constructor <;> linarith [h2.1, h2.2, h3.1, h3.2]

theorem exists_retr_of_eq_zero {α : Ω} (hα : ∀ x, g α x = 0) (hB : α ∉ B) : ∃ r, Retr g B α r := by
  classical
  refine ⟨fun x b => if b ∈ B then x b else 0, fun x b hb => ite_eq_left hb, ?_,
    ⟨0, fun x => ite_eq_right hB⟩, fun x => ?_⟩
  · simpa only [hα] using uCont_const (g := g) (B := B) 0
  · obtain ⟨p, h1, h2, h3, h4⟩ := exists_segment x fun b => if b ∈ B then x b else 0
    refine ⟨p, h1, h2, fun t b hb => h3 t b (ite_eq_left hb).symm, fun t s => ⟨h4 t s α, ?_⟩⟩
    rw [hα, hα, sub_self, abs_zero]
    exact abs_nonneg _

variable [LinearOrder Ω]

/-- The function g(α) is given by a ladder. -/
structure Rung (g : Ω → (Ω → I) → ℝ) (α : Ω) (f : ℕ → (Ω → I) → ℝ) (η : ℕ → Ω) (ν : ℕ → Bool)
    (M : Set ℕ) (β : Ω) : Prop where
  lt : β < α
  ladder : Ladder α η
  nonneg : ∀ n x, 0 ≤ f n x
  le_one : ∀ n x, f n x ≤ 1
  disj : ∀ n m, n ≠ m → ∀ x, f n x = 0 ∨ f m x = 0
  ucont : ∀ n, UCont g (Iio β) (f n)
  dep : ∀ n, DependsOn (f n) (Iio β)
  value : ∀ n ∈ M, ∀ x, f n x ≠ 0 → g α x = f n x * dir (ν n) (x (η n))
  zero : ∀ x, (∀ n ∈ M, f n x = 0) → g α x = 0

/-- A ladder family with given ladders. -/
def LadderFam (η : Ω → ℕ → Ω) (g : Ω → (Ω → I) → ℝ) : Prop :=
  ∀ α, (∀ x, g α x = 0) ∨ ∃ f ν M β, Rung g α f (η α) ν M β

variable {α β : Ω} {f : ℕ → (Ω → I) → ℝ} {η : ℕ → Ω} {ν : ℕ → Bool} {M : Set ℕ}

theorem Rung.exists_retr (h : Rung g α f η ν M β) (hα : α ∉ B) (hβ : Iio β ⊆ B)
    (hfin : {n | η n ∈ B}.Finite) : ∃ r, Retr g B α r := by
  classical
  let r : (Ω → I) → Ω → I := fun x b =>
    if b ∈ B then x b else if h : ∃ n, η n = b then dirZero (ν h.choose) else 0
  have hr (x : Ω → I) (b : Ω) (hb : b ∈ B) : r x b = x b := ite_eq_left hb
  have hr' (x : Ω → I) (n : ℕ) (hn : η n ∉ B) : dir (ν n) (r x (η n)) = 0 := by
    have h1 : ∃ m, η m = η n := ⟨n, rfl⟩
    have h2 : h1.choose = n := h.ladder.strictMono.injective h1.choose_spec
    simp only [r, ite_eq_right hn, dite_eq_left h1]
    rw [h2]
    exact dir_dirZero _
  have hf (x y : Ω → I) (hxy : ∀ b ∈ B, x b = y b) (n : ℕ) : f n x = f n y :=
    h.dep n fun b hb => hxy b (hβ hb)
  let N : Finset ℕ := hfin.toFinset.filter (· ∈ M)
  have hN (n : ℕ) : n ∈ N ↔ η n ∈ B ∧ n ∈ M := by simp [N]
  have key (x : Ω → I) : g α (r x) = ∑ n ∈ N, f n x * dir (ν n) (x (η n)) := by
    by_cases hx : ∃ n ∈ M, f n x ≠ 0
    · obtain ⟨n, hn, hnx⟩ := hx
      have h1 : f n (r x) = f n x := hf _ _ (hr x) n
      rw [h.value n hn _ (h1 ▸ hnx), h1]
      have h2 (m : ℕ) (hm : m ≠ n) : f m x * dir (ν m) (x (η m)) = 0 :=
        mul_eq_zero_of_left ((h.disj m n hm x).resolve_right hnx) _
      by_cases h3 : η n ∈ B
      · rw [Finset.sum_eq_single n (fun m _ hm => h2 m hm) fun h4 => ?_, hr x _ h3]
        exact (h4 ((hN n).mpr ⟨h3, hn⟩)).elim
      · rw [hr' x n h3, mul_zero]
        refine (Finset.sum_eq_zero fun m hm => h2 m ?_).symm
        rintro rfl
        exact h3 ((hN m).mp hm).1
    · push Not at hx
      rw [h.zero _ fun n hn => (hf _ _ (hr x) n).trans (hx n hn)]
      exact (Finset.sum_eq_zero fun n hn => mul_eq_zero_of_left (hx n ((hN n).mp hn).2) _).symm
  refine ⟨r, hr, ?_, ?_, fun x => ?_⟩
  · simp only [key]
    refine uCont_sum N fun n hn => ((h.ucont n).mono hβ).mul (uCont_dir _ ((hN n).mp hn).1)
      (fun x => ?_) fun x => abs_dir_le _ _
    rw [abs_of_nonneg (h.nonneg n x)]
    exact h.le_one n x
  · refine ⟨if h : ∃ n, η n = α then dirZero (ν h.choose) else 0, fun x => ?_⟩
    simp only [r, ite_eq_right hα]
  · obtain ⟨p, h1, h2, h3, h4⟩ := exists_segment x (r x)
    have h5 (t : I) (b : Ω) (hb : b ∈ B) : p t b = x b := h3 t b (hr x b hb).symm
    refine ⟨p, h1, h2, h5, fun t s => ⟨h4 t s α, ?_⟩⟩
    have h6 (t : I) (n : ℕ) : f n (p t) = f n x := hf _ _ (h5 t) n
    by_cases hx : ∃ n ∈ M, f n x ≠ 0
    · obtain ⟨n, hn, hnx⟩ := hx
      rw [h.value n hn _ (h6 t n ▸ hnx), h.value n hn _ (h6 s n ▸ hnx), h6, h6, ← mul_sub, abs_mul,
        abs_dir_sub, abs_of_nonneg (h.nonneg n x)]
      exact (mul_le_of_le_one_left (abs_nonneg _) (h.le_one n x)).trans (h4 t s _)
    · push Not at hx
      rw [h.zero _ fun n hn => (h6 t n).trans (hx n hn),
        h.zero _ fun n hn => (h6 s n).trans (hx n hn), sub_self, abs_zero]
      exact abs_nonneg _

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
