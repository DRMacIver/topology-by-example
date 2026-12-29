/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TrackSpace.Exchange
import Mathlib.Tactic

/-!
# How much of each path to exchange

For finitely many tests require that all discrepancies up to time t be
at most ε(2 − t). Stop the first time this holds with equality, or at
the end. The strict decrease of the bound forces uniqueness, and the
closed graph then gives continuous dependence on the pair of tracks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TrackSpace

variable {F : Type} [MetricSpace F] [Zero F]

/-- A finite set of tests and a positive tolerance. -/
structure Test (F : Type) where
  /-- The functions examined. -/
  sample : Finset F
  /-- The error scale for these tests. -/
  tol : ℝ
  /-- Strict decrease of the allowed error uses positivity. -/
  pos : 0 < tol

namespace Test

variable (a : Test F)

/-- The discrepancy at a time truncated at s. -/
def gap (p : Track F × Track F) (s : I) (f : F) (t : I) :=
  |p.1.val f (min s t) - p.2.val f (min s t)|

/-- The non-strict stopping test. -/
def Good (p : Track F × Track F) (s : I) : Prop :=
  ∀ f ∈ a.sample, ∀ t, gap p s f t ≤ (2 - (s : ℝ)) * a.tol

/-- The strict stopping test. -/
def Strict (p : Track F × Track F) (s : I) : Prop :=
  ∀ f ∈ a.sample, ∀ t, gap p s f t < (2 - (s : ℝ)) * a.tol

theorem good_closed : IsClosed {w : (Track F × Track F) × I | a.Good w.1 w.2} := by
  simp only [Good, ofPred_forall]
  refine isClosed_iInter fun f ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun t ↦
    isClosed_le ?_ (by fun_prop)
  exact ((eval continuous_fst.fst continuous_const (continuous_snd.min continuous_const)).sub
    (eval continuous_fst.snd continuous_const (continuous_snd.min continuous_const))).abs

theorem strict_open : IsOpen {w : (Track F × Track F) × I | a.Strict w.1 w.2} := by
  change IsOpen {w : (Track F × Track F) × I |
    ∀ f ∈ a.sample, ∀ t, gap w.1 w.2 f t < (2 - (w.2 : ℝ)) * a.tol}
  simp only [ofPred_forall]
  refine isOpen_biInter_finset (fun f _ ↦ ?_)
  let C := {z : ((Track F × Track F) × I) × I |
    (2 - (z.1.2 : ℝ)) * a.tol ≤ gap z.1.1 z.1.2 f z.2}
  have hc : IsClosed C := by
    refine isClosed_le (by fun_prop) ?_
    exact ((eval continuous_fst.fst.fst continuous_const
      (continuous_fst.snd.min continuous_snd)).sub
        (eval continuous_fst.fst.snd continuous_const (continuous_fst.snd.min continuous_snd))).abs
  convert (isClosedMap_fst_of_compactSpace C hc).isOpen_compl using 1
  ext w
  simp [C, not_le]

theorem strict_of_lt (p : Track F × Track F) {s t : I} (h : s < t) (ht : a.Good p t) :
    a.Strict p s := by
  intro f hf u
  have hk := ht f hf (min s u)
  rw [gap, min_eq_right ((min_le_left _ _).trans h.le)] at hk
  exact hk.trans_lt (mul_lt_mul_of_pos_right
    (sub_lt_sub_left (show (s : ℝ) < t from h) _) a.pos)

/-- The last valid time is the endpoint or some bound is attained. -/
def Stops (p : Track F × Track F) (s : I) : Prop :=
  a.Good p s ∧ (s = 1 ∨ ¬a.Strict p s)

theorem stops_le {p : Track F × Track F} {s t : I} (hs : a.Stops p s)
    (ht : a.Good p t) : t ≤ s := by
  by_contra! h
  rcases hs.2 with rfl | hn
  · exact h.not_ge le_top
  exact hn (a.strict_of_lt p h ht)

theorem stop_exists (p : Track F × Track F) : ∃ s : I, a.Stops p s := by
  let B : Set I := {s | a.Good p s}
  have hc : IsClosed B := a.good_closed.preimage (continuous_const.prodMk continuous_id)
  have h0 : (0 : I) ∈ B := by
    intro f _ t
    rw [gap, min_eq_left (show (0 : I) ≤ t from bot_le), p.1.property.1, p.2.property.1,
      sub_zero, abs_zero]
    change 0 ≤ (2 - (0 : ℝ)) * a.tol
    exact mul_nonneg (by norm_num) a.pos.le
  obtain ⟨s, hs, hm⟩ := hc.isCompact.exists_isGreatest ⟨0, h0⟩
  refine ⟨s, hs, or_iff_not_imp_left.mpr fun hne hst ↦ ?_⟩
  have : NeBot (𝓝[>] s) :=
    nhdsGT_neBot_of_exists_gt ⟨1, lt_of_le_of_ne (show s ≤ (1 : I) from le_top) hne⟩
  have he : ∀ᶠ t in 𝓝[>] s, a.Strict p t :=
    mem_nhdsWithin_of_mem_nhds
      ((a.strict_open.preimage (continuous_const.prodMk continuous_id)).mem_nhds hst)
  obtain ⟨t, ht, hlt⟩ := (he.and self_mem_nhdsWithin).exists
  exact (show s < t from hlt).not_ge (hm (show t ∈ B from fun f hf u ↦ (ht f hf u).le))

/-- Stopping time on a pair of tracks. -/
def cutoff (p : Track F × Track F) := (a.stop_exists p).choose

theorem cutoff_stops (p : Track F × Track F) : a.Stops p (a.cutoff p) :=
  (a.stop_exists p).choose_spec

theorem cutoff_eq {p : Track F × Track F} {s : I} (hs : a.Stops p s) : a.cutoff p = s :=
  le_antisymm (a.stops_le hs (a.cutoff_stops p).1) (a.stops_le (a.cutoff_stops p) hs.1)

theorem continuous_cutoff : Continuous a.cutoff := by
  apply continuous_of_isClosed_graph
  have he : a.cutoff.graph = {w : (Track F × Track F) × I | a.Stops w.1 w.2} := by
    ext ⟨p, s⟩
    change a.cutoff p = s ↔ a.Stops p s
    exact ⟨fun h ↦ h ▸ a.cutoff_stops p, a.cutoff_eq⟩
  rw [he]
  exact a.good_closed.inter
    ((isClosed_eq continuous_snd continuous_const).union a.strict_open.isClosed_compl)

end Test

end TopologyByExample.OpenProblems.Resolved.TrackSpace
