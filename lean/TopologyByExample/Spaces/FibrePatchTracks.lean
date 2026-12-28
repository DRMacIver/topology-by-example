/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchCoherence

/-!
# Continuity of the label on a patch

Away from the centre one clopen restriction reduces continuity to
the child patch. At the centre avoid finitely many initial blocks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.Forest

open Set PiNat TopologicalSpace Topology Filter
open TwinPatches (cyl_mem)

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] (T : Forest Y)

theorem centre {x : Point Y} {q : Branch Y} (h : T.branch x = some q)
    (ih : ∀ n, Tracks (T.patch (q.child n))) {U : Set Y} (hu : U ∈ 𝓝 x.2) :
    ∃ k, ∀ z ∈ T.patch x, z.1 ∈ cylinder x.1 k → z.2 ∈ U := by
  obtain ⟨N, hn⟩ := eventually_atTop.mp (base_shrink hu)
  have hc : IsClosed (⋃ n ∈ Iio N, q.zone n) :=
    (finite_Iio N).isClosed_biUnion (fun n _ ↦ (q.clopen n).1)
  have hm : x.1 ∈ (⋃ n ∈ Iio N, q.zone n)ᶜ := by
    intro h'
    obtain ⟨n, _, hh⟩ := mem_iUnion₂.mp h'
    exact (T.valid h).avoid n hh
  obtain ⟨k, hk⟩ := cyl_mem (hc.isOpen_compl.mem_nhds hm)
  refine ⟨k, ?_⟩
  rw [T.decompose h]
  rintro z (rfl | hz) he
  · exact mem_of_mem_nhds hu
  obtain ⟨n, hp, hb⟩ := mem_iUnion.mp hz
  have hl : N ≤ n := le_of_not_gt fun hh ↦ hk he (mem_iUnion₂.mpr ⟨n, hh, hb.1⟩)
  exact hn n hl (q.small x n _ (T.valid h) (T.mem _) (ih n) hp hb)

theorem tracks (x : Point Y) : Tracks (T.patch x) := by
  induction x using T.wf.induction with
  | h x ih =>
    intro y hy U hu
    cases h : T.branch x with
    | none =>
      rw [T.singleton h] at hy ⊢
      obtain rfl : y = x := hy
      refine ⟨0, ?_⟩
      rintro z rfl _
      exact mem_of_mem_nhds hu
    | some q =>
      by_cases e : y = x
      · subst y
        exact T.centre h (fun n ↦ ih _ ⟨q, h, n, rfl⟩) hu
      rw [T.decompose h] at hy
      obtain ⟨n, hp, hn⟩ := mem_iUnion.mp (hy.resolve_left e)
      obtain ⟨l, hl⟩ := ih _ ⟨q, h, n, rfl⟩ y hp U hu
      obtain ⟨k, hk⟩ := cyl_mem ((q.clopen_block x n (T.patch (q.child n))).2.mem_nhds
        (show y.1 ∈ _ from hn))
      refine ⟨max k l, fun z hz he ↦ hl z ?_ (cylinder_anti _ (le_max_right _ _) he)⟩
      exact (T.restriction h (hk (cylinder_anti _ (le_max_left _ _) he))).mp hz

end TopologyByExample.FibrePatches.Forest
