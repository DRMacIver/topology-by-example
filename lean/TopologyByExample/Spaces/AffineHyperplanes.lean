/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CoherentTotallyDisconnected

/-!
# The topology of complements of finite-coordinate affine hyperplanes

Affine maps taking prescribed ordered pairs to one another give
two-transitivity. Perturbing a sequence on a line in successively
higher coordinates gives it discrete range without disturbing its
convergence to every point of the line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.AffineHyperplanes

/-- Real sequences. -/
@[ext] structure Space where
  /-- The sequence of coordinates. -/
  coord : ℕ → ℝ

/-- A displacement by a multiple of the vector from z to y. -/
def step (x y z : Space) (t : ℝ) : Space :=
  ⟨fun i ↦ x.coord i + t * (y.coord i - z.coord i)⟩

/-- An affine function depending on finitely many coordinates. -/
structure Test (f : Space → ℝ) : Prop where
  /-- The affine identity. -/
  affine : ∀ x y z t, f (step x y z t) = f x + t * (f y - f z)
  /-- The finite dependence condition. -/
  bounded : ∃ N : ℕ, ∀ x y, (∀ i < N, x.coord i = y.coord i) → f x = f y

instance : TopologicalSpace Space :=
  generateFrom {U | ∃ f, Test f ∧ U = {x | f x ≠ 0}}

private theorem op {f : Space → ℝ} (h : Test f) : IsOpen {x | f x ≠ 0} :=
  isOpen_generateFrom_of_mem ⟨f, h, rfl⟩

private theorem coord (i : ℕ) : Test (fun x ↦ x.coord i) :=
  ⟨fun _ _ _ _ ↦ rfl, i + 1, fun _ _ h ↦ h _ (Nat.lt_succ_self i)⟩

private theorem const (r : ℝ) : Test (fun _ ↦ r) :=
  ⟨fun _ _ _ _ ↦ by simp, 0, fun _ _ _ ↦ rfl⟩

private theorem Test.add {f g : Space → ℝ} (hf : Test f) (hg : Test g) :
    Test (fun x ↦ f x + g x) := by
  obtain ⟨m, hm⟩ := hf.bounded
  obtain ⟨n, hn⟩ := hg.bounded
  refine ⟨fun x y z t ↦ ?_, max m n, fun x y h ↦ ?_⟩
  · rw [hf.affine, hg.affine]
    ring
  rw [hm x y (fun i hi ↦ h i (by omega)), hn x y (fun i hi ↦ h i (by omega))]

instance : T1Space Space := by
  refine ⟨fun a ↦ isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr ?_)⟩
  intro x hx
  obtain ⟨i, hi⟩ := Function.ne_iff.mp (show x.coord ≠ a.coord from fun h ↦ hx (Space.ext h))
  refine ⟨_, ?_, op ((coord i).add (const (-a.coord i))), by
    simpa [sub_eq_add_neg] using (sub_ne_zero.mpr hi)⟩
  intro y hy he
  have h : y = a := he
  subst y
  exact hy (add_neg_cancel _)

private theorem sep {a b c d : Space} (h₁ : a ≠ b) (h₂ : c ≠ d) :
    ∃ f, Test f ∧ f a ≠ f b ∧ f c ≠ f d := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp (show a.coord ≠ b.coord from fun h ↦ h₁ (Space.ext h))
  obtain ⟨j, hj⟩ := Function.ne_iff.mp (show c.coord ≠ d.coord from fun h ↦ h₂ (Space.ext h))
  by_cases h : c.coord i = d.coord i
  · by_cases h' : a.coord j = b.coord j
    · exact ⟨_, (coord i).add (coord j), by simpa [h'], by simpa [h]⟩
    exact ⟨_, coord j, h', hj⟩
  exact ⟨_, coord i, hi, h⟩

private def scale (f : Space → ℝ) (a b x : Space) : ℝ := (f x - f a) / (f b - f a)

private def send (f : Space → ℝ) (a b c d x : Space) : Space :=
  step (step (step x c a 1) d c (scale f a b x)) a b (scale f a b x)

private theorem cancel {f : Space → ℝ} (hf : Test f) (a b c d : Space)
    (h₁ : f a ≠ f b) (h₂ : f c ≠ f d) :
    Function.LeftInverse (send f c d a b) (send f a b c d) := by
  intro x
  have hs : scale f c d (send f a b c d x) = scale f a b x := by
    simp only [scale, send, hf.affine]
    field_simp [sub_ne_zero.mpr h₁.symm, sub_ne_zero.mpr h₂.symm]
    ring
  unfold send at hs ⊢
  rw [hs]
  ext i
  simp only [step]
  ring

private theorem continuous_send {f : Space → ℝ} (hf : Test f) (a b c d : Space) :
    Continuous (send f a b c d) := by
  apply continuous_generateFrom_iff.mpr
  rintro _ ⟨g, hg, rfl⟩
  apply op (f := g ∘ send f a b c d)
  obtain ⟨m, hm⟩ := hf.bounded
  obtain ⟨n, hn⟩ := hg.bounded
  refine ⟨fun x y z t ↦ ?_, max m n, fun x y h ↦ ?_⟩
  · simp only [Function.comp_apply, send, hg.affine, scale, hf.affine]
    ring
  apply hn
  intro i hi
  simp only [send, step, scale, hm x y (fun i hi ↦ h i (by omega)), h i (by omega)]

/-- Affine homeomorphisms act transitively on ordered pairs of distinct sequences. -/
theorem two : StronglyTwoHomogeneousSpace Space := by
  constructor
  intro a b c d hab hcd
  obtain ⟨f, hf, h₁, h₂⟩ := sep hab hcd
  refine ⟨⟨⟨_, _, cancel hf a b c d h₁ h₂, cancel hf c d a b h₂ h₁⟩,
    continuous_send hf a b c d, continuous_send hf c d a b⟩, ?_, ?_⟩
  · change send f a b c d a = c
    ext i
    simp [send, step, scale]
  change send f a b c d b = d
  ext i
  simp [send, step, scale, sub_ne_zero.mpr h₁.symm]
  ring

/-- The first coordinate axis. -/
def line (t : ℝ) : Space := ⟨fun i ↦ if i = 0 then t else 0⟩

/-- An infinite sequence with discrete range. -/
def seq (n : ℕ) : Space :=
  ⟨fun i ↦ if i = n + 1 then 1 else (line n).coord i⟩

instance : Nontrivial Space :=
  ⟨line 0, line 1, fun he ↦ by
    have := congrArg (fun x ↦ x.coord 0) he
    simp [line] at this⟩

private theorem on_line {f : Space → ℝ} (hf : Test f) (t : ℝ) :
    f (line t) = f (line 0) + t * (f (line 1) - f (line 0)) := by
  rw [← hf.affine]
  congr 1
  ext i
  by_cases h : i = 0 <;> simp [step, line, h]

/-- Every point of the axis is a limit of the same sequence. -/
theorem tendsto_seq (t : ℝ) : Tendsto seq atTop (𝓝 (line t)) := by
  apply tendsto_nhds_generateFrom_iff.mpr
  rintro _ ⟨f, hf, rfl⟩ (ht : f (line t) ≠ 0)
  have he : ∀ᶠ n : ℕ in atTop, f (line n) ≠ 0 := by
    by_cases hz : f (line 1) = f (line 0)
    · refine Eventually.of_forall fun n ↦ ?_
      rw [on_line hf t, hz] at ht
      rw [on_line hf, hz]
      simpa using ht
    by_cases h : ∃ k : ℕ, f (line k) = 0
    · obtain ⟨k, hk⟩ := h
      refine eventually_atTop.mpr ⟨k + 1, fun n hn he ↦ ?_⟩
      rw [on_line hf] at hk he
      have hnk : (n : ℝ) = k :=
        mul_right_cancel₀ (sub_ne_zero.mpr hz) (add_left_cancel (he.trans hk.symm))
      exact Nat.ne_of_gt hn (Nat.cast_injective hnk)
    exact Eventually.of_forall fun n hn ↦ h ⟨n, hn⟩
  obtain ⟨N, hN⟩ := hf.bounded
  filter_upwards [he, eventually_ge_atTop N] with n hn hn'
  change f (seq n) ≠ 0
  rw [hN (seq n) (line n) (fun i hi ↦ by simp [seq, show i ≠ n + 1 by omega])]
  exact hn

private theorem coord_mem (n m : ℕ) : (seq m).coord (n + 1) ≠ 0 ↔ n = m := by
  simp [seq, line]

private theorem seq_inj : Function.Injective seq := by
  intro n m h
  apply (coord_mem n m).mp
  rw [← h]
  exact (coord_mem n n).mpr rfl

/-- The range of the sequence is discrete despite having many limits. -/
theorem discrete : IsDiscrete (range seq) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  refine ⟨_, op (coord (n + 1)), ?_⟩
  ext x
  constructor
  · rintro ⟨h, ⟨m, rfl⟩⟩
    exact congrArg seq ((coord_mem n m).mp h).symm
  rintro (rfl : x = seq n)
  exact ⟨(coord_mem n n).mpr rfl, mem_range_self n⟩

open CoherentTotallyDisconnected in
/-- Adding either of two limits to the sequence gives compact saturated sets with
noncompact intersection. -/
theorem not_coherent : ¬ CoherentSpace Space := by
  intro h
  have hc := h.isCompact_inter _ _ (tendsto_seq 0).isCompact_insert_range
    (isSaturated_of_t1 _) (tendsto_seq 1).isCompact_insert_range (isSaturated_of_t1 _)
  have hn : line 0 ≠ line 1 := by
    intro he
    have := congrArg (fun x ↦ x.coord 0) he
    simp [line] at this
  have he : insert (line 0) (range seq) ∩ insert (line 1) (range seq) = range seq := by
    ext y
    constructor
    · rintro ⟨rfl | h, hy | h'⟩
      · exact (hn hy).elim
      · exact h'
      · exact h
      · exact h
    exact fun hy ↦ ⟨Or.inr hy, Or.inr hy⟩
  rw [he] at hc
  exact infinite_range_of_injective seq_inj (hc.finite discrete)

end TopologyByExample.AffineHyperplanes
