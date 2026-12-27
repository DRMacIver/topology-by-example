/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchTracks
public import TopologyByExample.Spaces.TwinPatchCompact
public import TopologyByExample.Spaces.FibrePatchLocal

/-!
# Compactness and convergence in a labelled forest

Late blocks lie over any given neighbourhood of the limiting
code, and every child belongs to the assembled patch.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.Forest

open Set Filter Topology TopologicalSpace

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] (T : Forest Y)

theorem countable (x : Point Y) : (T.patch x).Countable := by
  induction x using T.wf.induction with
  | h x ih =>
    cases h : T.branch x with
    | none => rw [T.singleton h]; exact countable_singleton _
    | some q =>
      rw [T.decompose h]
      exact (countable_iUnion fun n ↦
        (ih (q.child n) ⟨q, h, n, rfl⟩).mono inter_subset_left).insert _

theorem compact (x : Point Y) : IsCompact (Prod.fst '' T.patch x) := by
  induction x using T.wf.induction with
  | h x ih =>
    cases h : T.branch x with
    | none => rw [T.singleton h, image_singleton]; exact isCompact_singleton
    | some q =>
      rw [T.decompose h, image_insert_eq, image_iUnion]
      simp only [image_inter_preimage]
      exact TwinPatches.compact_union (fun n ↦
        (ih (q.child n) ⟨q, h, n, rfl⟩).inter_right (q.clopen_block _ _ _).1)
        (fun U hu ↦ ((T.valid h).shrink U hu).mono fun _ hn ↦
          inter_subset_right.trans (inter_subset_left.trans hn))

/-- The coherent system determined by the branches. -/
def system : System Y :=
  ⟨T.patch, T.mem, T.injective, T.compact, T.countable, T.tracks, T.agree⟩

theorem tendsto {x : Point Y} {q : Branch Y} (h : T.branch x = some q) :
    Tendsto (fun n ↦ T.system.point (q.child n)) atTop (𝓝 (T.system.point x)) := by
  refine T.system.tendsto (fun n ↦ mem_image_of_mem _ (T.child_mem h n)) ?_
  exact tendsto_def.mpr fun U hu ↦ ((T.valid h).shrink U hu).mono
    fun n hn ↦ hn (q.inside n)

end TopologyByExample.FibrePatches.Forest
