/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import Mathlib.Tactic

/-!
# A compact space of paths indexed by tests

For each point of a compact space, evaluation of a continuous real
function gives a velocity. We use paths whose increments are Lipschitz
in the test function, with constant at most the length of the time
interval. This allows paths to exchange initial segments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TrackSpace

variable {F : Type} [MetricSpace F] [Zero F]

/-- Paths based at zero with increments controlled by the distance between tests. -/
def tracks (F : Type) [MetricSpace F] [Zero F] : Set (F → I → ℝ) :=
  {p | (∀ f, p f 0 = 0) ∧ (∀ t, p 0 t = 0) ∧
    ∀ f g s t, s ≤ t →
      |(p f t - p f s) - (p g t - p g s)| ≤ ((t : ℝ) - s) * dist f g}

/-- A track is a family of paths with the increment bound. -/
abbrev Track (F : Type) [MetricSpace F] [Zero F] := ↥(tracks F)

theorem time_bound (p : Track F) (f : F) (s t : I) (hst : s ≤ t) :
    |p.val f t - p.val f s| ≤ ((t : ℝ) - s) * dist f 0 := by
  simpa [p.property.2.1] using p.property.2.2 f 0 s t hst

theorem test_bound (p : Track F) (f g : F) (t : I) :
    |p.val f t - p.val g t| ≤ dist f g := by
  have h := p.property.2.2 f g 0 t (bot_le)
  simp [p.property.1] at h
  exact h.trans (mul_le_of_le_one_left dist_nonneg t.property.2)

theorem tracks_closed : IsClosed (tracks F) := by
  simp only [tracks, ofPred_and, ofPred_forall]
  refine IsClosed.inter (isClosed_iInter fun f ↦ isClosed_eq (by fun_prop) continuous_const)
    (IsClosed.inter (isClosed_iInter fun t ↦ isClosed_eq (by fun_prop) continuous_const) ?_)
  exact isClosed_iInter fun f ↦ isClosed_iInter fun g ↦ isClosed_iInter fun s ↦
    isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦ isClosed_le (by fun_prop) continuous_const

instance : CompactSpace (Track F) := by
  let B : Set (F → I → ℝ) := Set.pi univ fun f ↦
    Set.pi univ fun _ ↦ Icc (-dist f 0) (dist f 0)
  have hb : IsCompact B := isCompact_univ_pi fun _ ↦ isCompact_univ_pi fun _ ↦ isCompact_Icc
  apply isCompact_iff_compactSpace.mp (hb.of_isClosed_subset tracks_closed ?_)
  intro p hp f _ t _
  have h := test_bound (⟨p, hp⟩ : Track F) f 0 t
  simpa [hp.2.1, abs_le] using h

theorem continuous_entry (f : F) (t : I) : Continuous fun p : Track F ↦ p.val f t :=
  (continuous_apply t).comp ((continuous_apply f).comp continuous_subtypeVal)

theorem dist_time (p : Track F) (f : F) (s t : I) :
    dist (p.val f s) (p.val f t) ≤ dist s t * dist f 0 := by
  rw [Subtype.dist_eq]
  rcases le_total t s with h | h
  · rw [Real.dist_eq, Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr (show t.val ≤ s.val from h))]
    exact time_bound p f _ _ h
  rw [dist_comm, dist_comm s.val, Real.dist_eq, Real.dist_eq,
    abs_of_nonneg (sub_nonneg.mpr (show s.val ≤ t.val from h))]
  exact time_bound p f _ _ h

theorem eval {Z : Type} [TopologicalSpace Z] {p : Z → Track F} {f : Z → F} {t : Z → I}
    (hp : Continuous p) (hf : Continuous f) (ht : Continuous t) :
    Continuous fun z ↦ (p z).val (f z) (t z) := by
  apply continuous_iff_continuousAt.mpr
  intro z
  rw [ContinuousAt, tendsto_iff_dist_tendsto_zero]
  let u (w : Z) := (p w).val (f z) (t z)
  have hu : Continuous u := (continuous_entry _ _).comp hp
  let b (w : Z) := dist (f w) (f z) + dist (t w) (t z) * dist (f z) 0 + dist (u w) (u z)
  have hc : Continuous b := by unfold b; fun_prop
  have hb : b z = 0 := by simp [b]
  have htend : Tendsto b (𝓝 z) (𝓝 (b z)) := hc.continuousAt
  rw [hb] at htend
  refine squeeze_zero (fun _ ↦ dist_nonneg) ?_ htend
  intro w
  have h : dist ((p w).val (f w) (t w)) ((p w).val (f z) (t w)) ≤ dist (f w) (f z) := by
    rw [Real.dist_eq]
    exact test_bound _ _ _ _
  exact (dist_triangle _ (u w) _).trans (add_le_add
    ((dist_triangle _ ((p w).val (f z) (t w)) _).trans
      (add_le_add h (dist_time _ _ _ _))) le_rfl)

end TopologyByExample.OpenProblems.Resolved.TrackSpace
