/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedDisk.Rotation

/-!
# Blocking a prescribed projected path

At a boundary time of the path's visits to its assigned centre, add a countable family of
tests from shrinking time intervals. Their richness rules out a continuous direction at
that time, even if the path pauses there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.TwistedDisk

private theorem exists_window_centre (i : Request) (p : ℂ) (hp : p ∈ range i.val) :
    ∃ t : unitInterval, ∀ r : ℝ, 0 < r →
      p ∈ closure (i.val '' Metric.ball t r \ {p}) := by
  let A := {t | i.val t = p}
  have hclosed : IsClosed A := isClosed_eq i.val.continuous continuous_const
  have hno : ¬IsOpen A := by
    intro ho
    have hu := IsClopen.eq_univ (s := A) ⟨hclosed, ho⟩ hp
    have hall (s) : i.val s = p := show s ∈ A from hu.symm ▸ mem_univ s
    obtain ⟨x, y, _, hxy⟩ := i.property
    exact hxy ((hall x).trans (hall y).symm)
  rw [isOpen_iff_mem_nhds] at hno
  push Not at hno
  obtain ⟨t, ht, hbad⟩ := hno
  refine ⟨t, fun r hr ↦ mem_closure_iff_nhds.mpr fun V hV ↦ ?_⟩
  have hpre : i.val ⁻¹' V ∈ 𝓝 t :=
    (i.val.continuous.continuousAt (x := t)) (U := V) (by rwa [show i.val t = p from ht])
  by_contra hn
  refine hbad (Filter.mem_of_superset (Filter.inter_mem hpre (Metric.ball_mem_nhds t hr)) ?_)
  rintro s ⟨hsV, hs⟩
  by_contra hsA
  exact hn ⟨i.val s, hsV, ⟨s, hs, rfl⟩, hsA⟩

/-- A rotation satisfying the closed-set tests that also blocks any continuous choice
of direction along the given path. -/
public theorem exists_block (S : Selection) (i : Request) :
    ∃ u : ℝ → Circle, ContinuousOn u (Ioi 0) ∧ (∀ s ∈ S.tests i, Rich (S.p i) u s) ∧
      ∀ z : unitInterval → Circle, Continuous z →
        (∀ t, i.val t ≠ S.p i → z t = dir (S.p i) u (i.val t)) → False := by
  obtain ⟨t, ht⟩ := exists_window_centre i (S.p i) (S.hits i)
  let window (n : ℕ) := i.val '' Metric.ball t (1 / (n + 1 : ℝ))
  have ha : ∀ s ∈ S.tests i ∪ range window, S.p i ∈ closure (s \ {S.p i}) := by
    rintro s (hs | ⟨n, rfl⟩)
    · exact S.accum i s hs
    · exact ht _ (by positivity)
  obtain ⟨u, hu, hrich⟩ := exists_rotation (S.p i) _
    ((S.small i).union (countable_range window)) ha
  refine ⟨u, hu, fun s hs ↦ hrich s (.inl hs), ?_⟩
  intro z hz he
  have : Nontrivial Circle := by
    refine ⟨⟨1, -1, fun h ↦ ?_⟩⟩
    have hn : (1 : ℂ) = -1 := congrArg (fun z : Circle ↦ (z : ℂ)) h
    norm_num at hn
  obtain ⟨a, ha⟩ := exists_ne (z t)
  have hε := half_pos (dist_pos.mpr ha)
  obtain ⟨δ, hδ, hclose⟩ := Metric.continuousAt_iff.mp (hz.continuousAt (x := t)) _ hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  obtain ⟨_, ⟨s, hs, rfl⟩, hne, _, hdist⟩ := hrich (window n) (.inr ⟨n, rfl⟩) a _ hε
  rw [← he s hne, dist_comm] at hdist
  have hs' := hclose (lt_trans (Metric.mem_ball.mp hs) hn)
  exact (dist_triangle a (z s) (z t)).not_gt (by linarith)

end TopologyByExample.TwistedDisk
