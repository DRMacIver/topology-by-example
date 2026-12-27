/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsTightness
public import TopologyByExample.Spaces.InitialRowsWindows
public import TopologyByExample.Theorems.GenericPoints
public import Mathlib.Topology.Sober

/-!
# The empty segment and unbounded branches

The empty segment belongs to every nonempty closed set. The truncations
of any fixed row are a chain without an upper bound, which excludes
quasi-sobriety.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] [Nonempty L] {D : Set (L → Bool)}

theorem nonempty (hd : Dense D) : Nonempty (Point D) := by
  obtain ⟨v, hv⟩ := hd.nonempty
  exact ⟨truncate (Classical.arbitrary L) ⟨v, hv⟩⟩

theorem focal [WellFoundedLT L] (hd : Dense D) : HasFocalPoint (Point D) := by
  obtain ⟨v, hv⟩ := hd.nonempty
  let a := wellFounded_lt.min univ (univ_nonempty (α := L))
  have ha (i : L) : a ≤ i := le_of_not_gt
    (wellFounded_lt.not_lt_min univ (mem_univ i))
  exact ⟨truncate a ⟨v, hv⟩, fun p ↦ specializes_iff.mpr
    ⟨ha p.ht, fun i hi ↦ ((ha i).not_gt hi).elim⟩⟩

variable [NoMaxOrder L]

theorem nontrivial (hd : Dense D) : Nontrivial (Point D) := by
  obtain ⟨v, hv⟩ := hd.nonempty
  let y : D := ⟨v, hv⟩
  let a := Classical.arbitrary L
  obtain ⟨b, h⟩ := exists_gt a
  exact ⟨truncate a y, truncate b y, fun he ↦ h.ne (congrArg Point.ht he)⟩

omit [Nonempty L] in
theorem no_isolated : ¬ HasIsolatedPoint (Point D) := by
  rintro ⟨p, hp⟩
  obtain ⟨b, hb⟩ := exists_gt p.ht
  have hs : truncate b (full p) ⤳ p := by
    refine specializes_iff.mpr ⟨hb.le, fun i hi ↦ ?_⟩
    exact (ite_eq_left (hi.trans hb)).trans (full_bit p hi).symm
  have he : truncate b (full p) = p := hs.mem_open hp (mem_singleton _)
  exact hb.ne' (congrArg Point.ht he)

theorem not_hyperconnected (hd : Dense D) : ¬ PreirreducibleSpace (Point D) := by
  intro h
  let i := Classical.arbitrary L
  let V (b : Bool) := window D {i} (fun _ ↦ b)
  have hv (b : Bool) : (univ ∩ V b).Nonempty := by
    rw [univ_inter]
    exact window_nonempty hd _ _
  obtain ⟨p, _, hp, hp'⟩ := h.isPreirreducible_univ (V false) (V true)
    (window_open _ _) (window_open _ _) (hv _) (hv _)
  exact Bool.false_ne_true ((hp i (Finset.mem_singleton_self _)).2.symm.trans
    (hp' i (Finset.mem_singleton_self _)).2)

theorem not_quasiSober (hd : Dense D) : ¬ QuasiSober (Point D) := by
  intro h
  obtain ⟨v, hv⟩ := hd.nonempty
  let y : D := ⟨v, hv⟩
  let S := range fun i : L ↦ truncate i y
  have hir : IsIrreducible S := by
    refine ⟨range_nonempty _, ?_⟩
    rintro U V hu hv ⟨_, ⟨i, rfl⟩, hi⟩ ⟨_, ⟨j, rfl⟩, hj⟩
    exact ⟨truncate (max i j) y, mem_range_self _,
      (longer y (le_max_left _ _)).mem_open hu hi,
      (longer y (le_max_right _ _)).mem_open hv hj⟩
  obtain ⟨p, hp⟩ := h.sober hir.closure isClosed_closure
  obtain ⟨a, ha⟩ := exists_gt p.ht
  have hh : p ⤳ truncate a y := specializes_iff_mem_closure.mpr
    (hp.def.symm ▸ subset_closure (show truncate a y ∈ S from mem_range_self a))
  exact ha.not_ge (specializes_iff.mp hh).1

theorem sequence [WellFoundedLT L] (hd : Dense D) :
    HasNontrivialConvergentSequence (Point D) := by
  obtain ⟨v, hv⟩ := hd.nonempty
  obtain ⟨p, hp⟩ := (focal hd).out
  let e := Infinite.natEmbedding L
  let f (n : ℕ) := truncate (e n) (⟨v, hv⟩ : D)
  refine ⟨f, p, fun _ _ he ↦ e.injective (congrArg Point.ht he), ?_⟩
  exact Filter.tendsto_def.mpr fun U hu ↦ Filter.Eventually.of_forall fun n ↦
    mem_of_mem_nhds ((hp (f n)).nhds_le_nhds hu)

end TopologyByExample.InitialRows
