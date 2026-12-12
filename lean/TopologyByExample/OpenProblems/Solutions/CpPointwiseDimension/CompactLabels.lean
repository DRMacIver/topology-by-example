/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpIntervalSquare.Matching
public import Mathlib.Topology.Order.ProjIcc

/-!
# Closed coordinate relations on compact models

A continuous threshold function turns each output reading into a number in the unit interval. A
separating input switch forces incompatible endpoint readings if two input points have the same
label over one output.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Function Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.CompactLabels0015

variable {K L J : Type} [TopologicalSpace K] [TopologicalSpace L]

/-- Each test is a continuous switch on the input compactification and a normalized
output reading on the output compactification. A switch near zero forces a low reading
and a switch near one forces a high reading. -/
def graph (s : J → C(K, I)) (v : J → C(L, I)) (δ : ℝ) : Set (L × K) :=
  {p | ∀ i, (((s i p.2 : ℝ) < δ → v i p.1 = 0) ∧
    (1 - (s i p.2 : ℝ) < δ → v i p.1 = 1))}

/-- The relation of all switch tests with fixed margin is closed. -/
theorem closed_graph (s : J → C(K, I)) (v : J → C(L, I)) (δ : ℝ) :
    IsClosed (graph s v δ) := by
  have eq : graph s v δ = ⋂ i : J,
      ({p : L × K | δ ≤ (s i p.2 : ℝ)} ∪ {p | v i p.1 = 0}) ∩
      ({p : L × K | δ ≤ 1 - (s i p.2 : ℝ)} ∪ {p | v i p.1 = 1}) := by
    ext p
    simp only [graph, mem_ofPred_eq, mem_iInter, mem_inter_iff, mem_union, ← not_lt,
      or_iff_not_imp_left, not_not]
  rw [eq]
  apply isClosed_iInter
  intro i
  have hs := continuous_subtypeVal.comp ((s i).continuous.comp (continuous_snd (X := L)))
  have hv := (v i).continuous.comp (continuous_fst (Y := K))
  exact ((isClosed_le continuous_const hs).union (isClosed_eq hv continuous_const)).inter
    ((isClosed_le continuous_const (continuous_const.sub hs)).union
        (isClosed_eq hv continuous_const))

/-- A separating switch precludes two inputs with the same labelled output. -/
theorem unique (s : J → C(K, I)) (v : J → C(L, I)) {δ : ℝ} (pos : 0 < δ)
    (sep : ∀ x x' : K, x ≠ x' → ∃ i, s i x = 0 ∧ s i x' = 1)
    {y : L} {x x' : K} (h : (y, x) ∈ graph s v δ) (h' : (y, x') ∈ graph s v δ) : x = x' := by
  by_contra hn
  obtain ⟨i, lo, hi⟩ := sep _ _ hn
  have hl := (h i).1 (by simp [lo, pos])
  have hh := (h' i).2 (by simp [hi, pos])
  exact zero_ne_one (hl.symm.trans hh)

/-- Clip a real reading to the unit interval after rescaling two rational thresholds. -/
noncomputable def clip (a b : ℚ) (r : ℝ) : I :=
  Set.projIcc 0 1 zero_le_one ((r - a) / (b - a))

/-- Clipping is continuous in the reading. -/
theorem cclip (a b : ℚ) : Continuous (clip a b) :=
  continuous_projIcc.comp ((continuous_id.sub continuous_const).div_const _)

/-- Readings below the lower threshold give zero. -/
theorem clip_left {a b : ℚ} (hab : a < b) {r : ℝ} (h : r ≤ a) : clip a b r = 0 := by
  apply Subtype.ext
  change max 0 (min 1 _) = (0 : ℝ)
  have d : 0 < (b : ℝ) - a := sub_pos.mpr (by exact_mod_cast hab)
  exact max_eq_left ((min_le_right ..).trans
      (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr h) d.le))

/-- Readings above the upper threshold give one. -/
theorem clip_right {a b : ℚ} (hab : a < b) {r : ℝ} (h : (b : ℝ) ≤ r) : clip a b r = 1 := by
  apply Subtype.ext
  change max 0 (min 1 _) = (1 : ℝ)
  have d : 0 < (b : ℝ) - a := sub_pos.mpr (by exact_mod_cast hab)
  rw [min_eq_left, max_eq_right zero_le_one]
  exact (le_div_iff₀ d).mpr (by linarith)

/-- Countably many threshold switches separate every ordered pair in a space
whose real - valued coordinates separate points. -/
noncomputable def switch {C : Type} (f : C → ContinuousMap K ℝ)
    (j : C × Bool × ℚ × ℚ) : ContinuousMap K I :=
  let t := if j.2.1 then -f j.1 else f j.1
  ⟨fun x ↦ clip j.2.2.1 j.2.2.2 (t x), (cclip ..).comp t.continuous⟩

/-- Coordinate threshold switches distinguish any two ordered points. -/
theorem switches_separate {C : Type} (f : C → ContinuousMap K ℝ)
    (sep : ∀ x y : K, x ≠ y → ∃ i, f i x ≠ f i y) (x y : K) (hne : x ≠ y) :
    ∃ j, switch f j x = 0 ∧ switch f j y = 1 := by
  obtain ⟨i, hi⟩ := sep _ _ hne
  have h : ∃ d : Bool, (if d then -(f i x) else f i x) < (if d then -(f i y) else f i y) := by
    rcases lt_or_gt_of_ne hi with h|h
    · exact ⟨false, h⟩
    · exact ⟨true, neg_lt_neg h⟩
  obtain ⟨d, hd⟩ := h
  obtain ⟨a, hxa, hay⟩ := exists_rat_btwn hd
  obtain ⟨b, hab, hby⟩ := exists_rat_btwn hay
  have hab' : a < b := by exact_mod_cast hab
  refine ⟨(i, d, a, b), ?_, ?_⟩
  · apply clip_left hab'
    cases d <;> exact hxa.le
  · apply clip_right hab'
    cases d <;> exact hby.le

end TopologyByExample.OpenProblems.Solutions.CompactLabels0015
