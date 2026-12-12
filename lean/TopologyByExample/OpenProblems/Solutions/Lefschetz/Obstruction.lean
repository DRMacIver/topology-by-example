/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Trace
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Support
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.FillHomotopy
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Uniform

/-!
# The trace obstruction on small simplices

Postcompose a finite approximation with a chain contraction, then subdivide until all
outputs are small. On small simplices the homotopy identity recovers the subdivided
approximation, whose images avoid the original simplex. On larger simplices both
terms of the identity have small support. In either case the diagonal entries vanish,
contradicting the trace identity in the augmented complex.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set

namespace TopologyByExample.Lefschetz

variable {X : Type*} [MetricSpace X]

private theorem bd_sd (n k : ℕ) (c : Ch X (n + 1)) :
    bd X n (((sdSingular ℚ X (n + 1)) ^ k) c) =
      ((sdSingular ℚ X n) ^ k) (bd X n c) :=
  LinearMap.congr_fun (concreteBoundary_comp_sdSingular_pow ℚ X n k) c

private theorem separated_diagonal {n : ℕ} (k : ℕ) (s : Simplex X n) (c : Ch X n)
    (h : ∀ t ∈ c.support, Disjoint (range s) (range t)) :
    ((sdSingular ℚ X n) ^ k) c s = 0 := by
  by_contra hne
  obtain ⟨t, ht, hs⟩ := mem_image_support ((sdSingular ℚ X n) ^ k)
    (Finsupp.mem_support_iff.mpr hne)
  have hx : s (.single 0) ∈ range s := mem_range_self _
  exact disjoint_left.mp (h t ht) hx (sd_range t k s hs hx)

/-- A bounded finite-output approximation preserving augmentation and commuting with
boundaries on small simplices must send some small simplex to a chain meeting it. -/
theorem obstruction [CompactSpace X] [RationallyAcyclicSpace X] {δ : ℝ} (hd : 0 < δ)
    (T : ∀ n, Ch X n →ₗ[ℚ] Ch X n) (hfin : ∀ n, FiniteOutput (T n))
    (ht : ∃ D, ∀ n ≥ D, T n = 0) (haug : ∀ c, aug X (T 0 c) = aug X c)
    (hbd : ∀ n (s : Simplex X (n + 1)), (∃ x, range s ⊆ Metric.ball x δ) →
      bd X n (T (n + 1) (vec s)) = T n (bd X n (vec s)))
    (hsep : ∀ n (s : Simplex X n), (∃ x, range s ⊆ Metric.ball x δ) →
      ∀ t ∈ (T n (vec s)).support, Disjoint (range s) (range t)) : False := by
  obtain ⟨b, H, hb, hzero, hsucc⟩ := global_contraction (X := X)
  let L (n : ℕ) := (H n).comp (T n)
  have hl (n : ℕ) : FiniteOutput (L n) := (hfin n).post (H n)
  obtain ⟨D, hD⟩ := ht
  have hL (n : ℕ) (hn : D ≤ n) : L n = 0 := by simp [L, hD n hn]
  obtain ⟨k, hk⟩ := uniform_small hd L hl ⟨D, hL⟩
  let R (n : ℕ) := ((sdSingular ℚ X (n + 1)) ^ k).comp (L n)
  refine trace_contradiction (Simplex X) (bd X) b hb R (fun n ↦ (hl n).post _)
    ⟨D, fun n hn ↦ by simp [R, hL n hn]⟩ ?_ ?_
  · intro s
    have hs : ∃ x, range s ⊆ Metric.ball x δ := by
      refine ⟨s (.single 0), ?_⟩
      rintro _ ⟨t, rfl⟩
      rw [Subsingleton.elim t (.single 0)]
      exact Metric.mem_ball_self hd
    have he := hzero (T 0 (vec s))
    rw [haug, vec, aug_single, one_smul] at he
    have hid : (sdSingular ℚ X 0) ^ k = LinearMap.id := by
      rw [sdSingular_zero, ← Module.End.one_eq_id, one_pow, Module.End.one_eq_id]
    change (bd X 0 (((sdSingular ℚ X 1) ^ k) (H 0 (T 0 (Finsupp.single s 1)))) + b) s = 0
    rw [bd_sd, hid, LinearMap.id_apply, he]
    simpa only [hid, LinearMap.id_apply, vec] using
      separated_diagonal k s (T 0 (vec s)) (hsep 0 s hs)
  · intro n s
    by_cases hs : ∃ x, range s ⊆ Metric.ball x δ
    · change (bd X (n + 1) (((sdSingular ℚ X (n + 2)) ^ k) (H (n + 1) (T (n + 1) (vec s)))) +
        ((sdSingular ℚ X (n + 1)) ^ k) (H n (T n (bd X n (vec s))))) s = 0
      rw [bd_sd, ← hbd n s hs, ← map_add, hsucc]
      exact separated_diagonal k s _ (hsep _ _ hs)
    · rw [Finsupp.add_apply]
      rw [← zero_add (0 : ℚ)]
      congr 1
      · apply Finsupp.notMem_support_iff.mp
        intro h
        obtain ⟨t, ht, i, he⟩ := mem_boundary h
        obtain ⟨x, hx⟩ := hk _ _ t ht
        apply hs
        rw [← he]
        refine ⟨x, ?_⟩
        rintro _ ⟨v, rfl⟩
        exact hx ⟨stdFaceMap i v, rfl⟩
      · exact Finsupp.notMem_support_iff.mp (fun h ↦ hs (hk _ _ s h))

end TopologyByExample.Lefschetz
