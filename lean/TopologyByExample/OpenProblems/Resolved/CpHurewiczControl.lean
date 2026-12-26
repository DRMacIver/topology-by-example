/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpTheoryAndFunctionSpacesPart02

/-!
# Finite controls for an embedding of pointwise function spaces

An output reading near the origin is controlled by a finite set of input points.
Minimizing that set makes each of its points necessary. A function violating the
control with one point removed detects whether a multiplier vanishes there.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.CpHurewicz

noncomputable section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The origin in the pointwise function space. -/
def zero (X : Type) [TopologicalSpace X] : CpSpace X :=
  CpDimensionQuotients.cpConst 0

/-- Multiply a function by a continuous switch. -/
def mul (s f : CpSpace X) : CpSpace X := CpDimensionQuotients.cpMul s f

/-- A scalar observation is controlled near a fixed input by finitely many evaluations. -/
theorem tube (o : CpSpace X → ℝ) (ho : Continuous o) (w : CpSpace X) (ε : ℝ) (he : 0 < ε) :
    ∃ T : Finset X, ∃ d : ℝ, 0 < d ∧ ∀ f : CpSpace X,
      (∀ t ∈ T, dist (f.val t) (w.val t) < d) → dist (o f) (o w) < ε :=
  CoordinateDim0015.tubes_on_family id id (fun f : CpSpace X ↦ f.val)
    (fun _ _ ↦ rfl) o ho w ε he

private theorem inverse_tests (F : CpSpace X → CpSpace Y) (hF : IsEmbedding F) (x : X) :
    ∃ G : Finset Y, ∃ δ : Y → ℝ, (∀ y, 0 < δ y) ∧
      ∀ f : CpSpace X, (∀ y ∈ G, |(F f).val y - (F (zero X)).val y| < δ y) →
        |f.val x| < 1 := by
  have h : {f : CpSpace X | |f.val x| < 1} ∈ 𝓝 (zero X) :=
    (isOpen_lt (CpDimensionQuotients.ceval x).abs continuous_const).mem_nhds
      (show |(0 : ℝ)| < 1 by norm_num)
  rw [hF.nhds_eq_comap] at h
  obtain ⟨W, hW, sub⟩ := mem_comap.mp h
  rw [show 𝓝 (F (zero X)) = comap (fun g : CpSpace Y ↦ g.val) (𝓝 (F (zero X)).val) from
    nhds_subtype {g : Y → ℝ | Continuous g} (F (zero X))] at hW
  obtain ⟨V, hV, sub'⟩ := mem_comap.mp hW
  rw [nhds_pi, Filter.mem_pi'] at hV
  obtain ⟨G, t, ht, inside⟩ := hV
  choose δ pos balls using fun y ↦ Metric.mem_nhds_iff.mp (ht y)
  refine ⟨G, δ, pos, fun f hf ↦ sub (sub' (inside ?_))⟩
  intro y hy
  apply balls y
  simpa only [Metric.mem_ball, Real.dist_eq] using hf y hy

private def Controls (A : Set (CpSpace X)) (o : CpSpace X → ℝ) (ε d : ℝ) (T : Finset X) :=
  ∀ f ∈ A, (∀ t ∈ T, |f.val t| < d) → |o f - o (zero X)| ≤ ε

private theorem minimal_tests (A : Set (CpSpace X)) (o : CpSpace X → ℝ)
    (ho : Continuous o) (ε : ℝ) (he : 0 < ε) :
    ∃ T : Finset X, ∃ d : ℝ, 0 < d ∧ Controls A o ε d T ∧
      ∀ t ∈ T, ∃ v ∈ A, (∀ u ∈ T, u ≠ t → |v.val u| < d) ∧
        ε < |o v - o (zero X)| := by
  classical
  obtain ⟨S, d, hd, force⟩ := tube o ho (zero X) ε he
  have ex : ∃ n, ∃ T : Finset X, T.card = n ∧ Controls A o ε d T := by
    refine ⟨S.card, S, rfl, fun f _ hf ↦ ?_⟩
    rw [← Real.dist_eq]
    apply (force f ?_).le
    intro u hu
    rw [Real.dist_eq]
    change |f.val u - 0| < d
    simpa only [sub_zero] using hf u hu
  obtain ⟨T, hT, good⟩ := Nat.find_spec ex
  refine ⟨T, d, hd, good, fun t ht ↦ ?_⟩
  have bad : ¬ Controls A o ε d (T.erase t) := by
    intro h
    exact Nat.find_min ex (show (T.erase t).card < Nat.find ex by
      rw [← hT]; exact Finset.card_erase_lt_of_mem ht) ⟨T.erase t, rfl, h⟩
  unfold Controls at bad
  push Not at bad
  obtain ⟨v, hv, small, large⟩ := bad
  exact ⟨v, hv, fun u hu hne ↦ small u (Finset.mem_erase.mpr ⟨hne, hu⟩), large⟩

/-- Each input point admits a fixed output and two thresholds detecting a positive
multiplier there. The family need only interpolate on finite sets of points that
its own functions distinguish from the chosen point. -/
theorem control (F : CpSpace X → CpSpace Y) (hF : IsEmbedding F) (A : Set (CpSpace X)) (x : X)
    (hA : ∀ G : Finset X, (∀ g ∈ G, ∃ s ∈ A, s.val x = 0 ∧ s.val g ≠ 0) →
      ∃ f ∈ A, f.val x = 1 ∧ ∀ g ∈ G, f.val g = 0) :
    ∃ v ∈ A, ∃ y : Y, ∃ a b : ℚ, 0 < a ∧ a < b ∧
      (b : ℝ) < |(F v).val y - (F (zero X)).val y| ∧
      ∀ s ∈ A, (∀ t, s.val t ∈ Set.Icc (0 : ℝ) 1) → mul s v ∈ A →
        (a : ℝ) < |(F (mul s v)).val y - (F (zero X)).val y| → 0 < s.val x := by
  classical
  obtain ⟨G, δ, pos, inverse⟩ := inverse_tests F hF x
  choose T d hd good drop using fun y ↦
    minimal_tests A (fun f ↦ (F f).val y) ((CpDimensionQuotients.ceval y).comp hF.continuous)
      (δ y / 2) (half_pos (pos y))
  have hit : ∃ y ∈ G, ∃ t ∈ T y, ∀ s ∈ A, s.val x = 0 → s.val t = 0 := by
    by_contra! miss
    obtain ⟨f, hf, hx, van⟩ := hA (G.biUnion T) (fun t ht ↦ by
      obtain ⟨y, hy, ht'⟩ := Finset.mem_biUnion.mp ht
      exact miss y hy t ht')
    have small := inverse f (fun y hy ↦ by
      refine lt_of_le_of_lt (good y f hf ?_) (half_lt_self (pos y))
      intro t ht
      rw [van t (Finset.mem_biUnion.mpr ⟨y, hy, ht⟩), abs_zero]
      exact hd y)
    simp [hx] at small
  obtain ⟨y, _, t, ht, vanish⟩ := hit
  obtain ⟨v, hv, small, large⟩ := drop y t ht
  obtain ⟨a, ha, ha'⟩ := exists_rat_btwn large
  obtain ⟨b, hb, hb'⟩ := exists_rat_btwn ha'
  have pa : (0 : ℝ) < a := (half_pos (pos y)).trans ha
  refine ⟨v, hv, y, a, b, by exact_mod_cast pa, by exact_mod_cast hb, hb', ?_⟩
  intro s hs bounds hm high
  by_contra! nonpos
  have hst := vanish s hs (le_antisymm nonpos (bounds x).1)
  apply (ha.trans high).not_ge
  apply good y (mul s v) hm
  intro u hu
  change |s.val u * v.val u| < d y
  by_cases he : u = t
  · rw [he, hst, zero_mul, abs_zero]
    exact hd y
  rw [abs_mul, abs_of_nonneg (bounds u).1]
  exact (mul_le_of_le_one_left (abs_nonneg _) (bounds u).2).trans_lt (small u hu he)

end

end TopologyByExample.OpenProblems.Solutions.CpHurewicz
