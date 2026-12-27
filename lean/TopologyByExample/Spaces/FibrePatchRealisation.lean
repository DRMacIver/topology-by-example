/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchAssignment
public import TopologyByExample.Spaces.FibrePatchCompact

/-!
# Simultaneous selections and the sample closure

The scheduled space supplies convergent selections for every job.
The closure of a single countable sample contains a full fibre
at every auxiliary code.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Filter Topology TopologicalSpace BernsteinRecursion

variable (Y : Type) [TopologicalSpace Y] [FirstCountableTopology Y] [Countable Y] [Nontrivial Y]

theorem scheduled_rich : (scheduled Y).system.Rich := by
  intro r
  obtain ⟨d, rfl⟩ := listing_surj Y r
  refine ⟨(at_targets Y d).choose, fun b ↦ placed Y d (.inl b), (schedule Y d).1.distinct,
    fun b ↦ ⟨fun n ↦ fresh Y d n _ b, ?_⟩⟩
  have ht := (scheduled Y).tendsto (assign_active Y (d, .inl b))
  simp only [(selected_target Y d b).2] at ht
  exact ht

/-- Points over the reserved countable dense sequence of codes. -/
def sample : Set (scheduled Y).system.Space :=
  range (fun s : ℕ × Y ↦ (scheduled Y).system.point (dense s.1, s.2))

theorem sample_countable : (sample Y).Countable := countable_range _

theorem sample_isolated {p : (scheduled Y).system.Space} (h : p ∈ sample Y) : IsOpen {p} := by
  obtain ⟨⟨n, y⟩, rfl⟩ := h
  have hn : (dense n, y) ∉ range (active Y) := by
    rintro ⟨z, hz⟩
    exact missed Y z.1 (position z.2) ⟨n, congrArg Prod.fst hz.symm⟩
  have h := (scheduled Y).system.open_sheet (dense n, y)
  change IsOpen ((scheduled Y).system.point '' (scheduled Y).patch _) at h
  rw [(scheduled Y).singleton (assign_none Y hn), image_singleton] at h
  exact h

theorem full_fibre (d : Index) (y : Y) :
    (scheduled Y).system.point (placed Y d (.inr false), y) ∈ closure (sample Y) := by
  refine mem_closure_of_tendsto ((scheduled Y).tendsto (assign_active Y (d, .inr y))) ?_
  refine Eventually.of_forall fun n ↦ ?_
  obtain ⟨k, hk⟩ := (selected_aux Y d y).2 n
  exact ⟨(k, y), congrArg (scheduled Y).system.point hk.symm⟩

theorem isolated (d : Index) (y : Y) :
    IsOpen {(scheduled Y).system.point (placed Y d (.inr true), y)} := by
  have h := (scheduled Y).system.open_sheet (placed Y d (.inr true), y)
  change IsOpen ((scheduled Y).system.point '' (scheduled Y).patch _) at h
  rw [(scheduled Y).singleton (assign_reserved Y d y), image_singleton] at h
  exact h

end TopologyByExample.FibrePatches
