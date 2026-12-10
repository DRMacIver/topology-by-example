/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.MetricSpace.Pseudo.Pi

/-!
# Disjoint grid refinements in finite cubes

Translated rational grids have disjoint possible cutting coordinates at different phases.
Each point of a finite cube therefore avoids the cuts at some phase, at every rational scale.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4624

/-- The finite cube used for the component of dimension `n`. -/
abbrev Cube (n : ℕ) := Fin n → unitInterval

private def phase (k : ℕ) : ℝ := k * Real.sqrt 2

/-- No coordinate of the point lies on a translated rational grid of this phase. -/
def Avoids {n : ℕ} (k : ℕ) (x : Cube n) : Prop :=
  ∀ i, Irrational ((x i : ℝ) - phase k)

private theorem unique_bad {z : ℝ} {k l : ℕ}
    (hk : ¬ Irrational (z - phase k)) (hl : ¬ Irrational (z - phase l)) : k = l := by
  classical
  obtain ⟨q, hq⟩ := not_not.mp hk
  obtain ⟨r, hr⟩ := not_not.mp hl
  by_contra h
  have hn : (k : ℤ) - l ≠ 0 := by exact_mod_cast sub_ne_zero.mpr (show (k : ℤ) ≠ l by omega)
  have hi := (irrational_intCast_mul_iff (m := (k : ℤ) - l)).2 ⟨hn, irrational_sqrt_two⟩
  apply hi
  refine ⟨r - q, ?_⟩
  push_cast
  unfold phase at hq hr
  linarith

/-- Finitely many coordinates rule out only finitely many phases. -/
theorem exists_avoids {n : ℕ} (x : Cube n) : ∃ k, Avoids k x := by
  classical
  let B (i : Fin n) : Set ℕ := {k | ¬ Irrational ((x i : ℝ) - phase k)}
  have hf : (⋃ i, B i).Finite := finite_iUnion fun i =>
    (show (B i).Subsingleton from fun _ ha _ hb => unique_bad ha hb).finite
  obtain ⟨k, hk⟩ := hf.exists_notMem
  exact ⟨k, fun i => by
    by_contra h
    exact hk (mem_iUnion.mpr ⟨i, h⟩)⟩

private def box {n : ℕ} (t e : ℝ) (b : Fin n → ℤ) : Set (Cube n) :=
  {x | ∀ i, t + b i * e < (x i : ℝ) ∧ (x i : ℝ) < t + (b i + 1) * e}

private theorem open_box {n : ℕ} (t e : ℝ) (b : Fin n → ℤ) : IsOpen (box t e b) := by
  have h (i : Fin n) : Continuous (fun x : Cube n => (x i : ℝ)) :=
    continuous_subtypeVal.comp (continuous_apply i)
  have he : box t e b = ⋂ i, {x : Cube n | t + b i * e < (x i : ℝ)} ∩
      {x : Cube n | (x i : ℝ) < t + (b i + 1) * e} := by
    ext x
    simp [box]
  rw [he]
  exact isOpen_iInter_of_finite fun i =>
    (isOpen_lt continuous_const (h i)).inter (isOpen_lt (h i) continuous_const)

/-- For any open cover, disjoint open boxes refine the cover and cover all points avoiding
the rational translates of the given phase. -/
theorem grid_refinement {n : ℕ} (k : ℕ) (U : Set (Set (Cube n)))
    (hU : ∀ V ∈ U, IsOpen V) (hc : ⋃₀ U = univ) :
    ∃ F : Set (Set (Cube n)), (∀ V ∈ F, IsOpen V ∧ ∃ W ∈ U, V ⊆ W) ∧
      F.PairwiseDisjoint id ∧ ∀ x, Avoids k x → x ∈ ⋃₀ F := by
  classical
  obtain ⟨δ, hd, hδ⟩ := lebesgue_number_lemma_of_metric_sUnion isCompact_univ hU hc.ge
  obtain ⟨q, hq, hqδ⟩ := exists_rat_btwn hd
  let e : ℝ := q
  have he : 0 < e := hq
  let t := phase k
  let F := {V : Set (Cube n) | ∃ b : Fin n → ℤ, V = box t e b ∧ V.Nonempty}
  refine ⟨F, ?_, ?_, ?_⟩
  · rintro _ ⟨b, rfl, x, hx⟩
    obtain ⟨W, hW, hb⟩ := hδ x (mem_univ _)
    refine ⟨open_box .., W, hW, fun y hy => hb ((dist_pi_lt_iff hd).2 fun i => ?_)⟩
    change |(y i : ℝ) - (x i : ℝ)| < δ
    rw [abs_lt]
    have := hx i
    have := hy i
    change 0 < e at he
    change e < δ at hqδ
    constructor <;> linarith
  · rintro V ⟨b, rfl, _⟩ W ⟨c, rfl, _⟩ hbc
    refine disjoint_left.mpr fun x hx hy => hbc ?_
    congr 1
    funext i
    have hb := hx i
    have hc' := hy i
    by_contra h
    rcases lt_or_gt_of_ne h with hlt | hgt
    · have h1 : (b i : ℝ) + 1 ≤ c i := by exact_mod_cast (show b i + 1 ≤ c i by omega)
      nlinarith [mul_le_mul_of_nonneg_right h1 he.le]
    · have h1 : (c i : ℝ) + 1 ≤ b i := by exact_mod_cast (show c i + 1 ≤ b i by omega)
      nlinarith [mul_le_mul_of_nonneg_right h1 he.le]
  · intro x hx
    let v (i : Fin n) := ((x i : ℝ) - t) / e
    let b (i : Fin n) := ⌊v i⌋
    have hb (i : Fin n) : (b i : ℝ) < v i := by
      refine (Int.floor_le _).lt_of_ne fun h => hx i ?_
      refine ⟨(b i : ℚ) * q, ?_⟩
      push_cast
      exact (eq_div_iff he.ne').mp h
    have hin : x ∈ box t e b := by
      intro i
      have h₁ := (lt_div_iff₀ he).mp (hb i)
      have h₂ := (div_lt_iff₀ he).mp (Int.lt_floor_add_one (v i))
      change t + b i * e < _ ∧ _ < t + (b i + 1) * e
      change (x i : ℝ) - t < ((b i : ℝ) + 1) * e at h₂
      constructor <;> linarith
    exact mem_sUnion.mpr ⟨_, ⟨b, rfl, x, hin⟩, hin⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4624
