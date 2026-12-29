/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Rebuild.Dense
public import TopologyByExample.Forcing.Tracked.Boundary.Lifting
public import TopologyByExample.Forcing.Tracked.Saturation

/-!
# Lifting the base, fibres and lines of the path space

All the paths obtained by adding just one mark to a finite path are
old. Continuity on such lines can therefore be tested on the traces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {H F a b x y p s i A B C D : ZFSet.{u}}

/-- The closed rows on the remainder are the exceptional sets. -/
def boundary (V : Set ZFSet.{u}) [TransitiveModel V] (H : ZFSet.{u}) : Boundary.{u} :=
  ⟨space V H, exceptions V⟩

namespace Agrees

theorem lines (g : Agrees V W H F (aleph1In W)) (hl : Lines V H (aleph1In V)) :
    Lines W F (aleph1In W) := by
  intro d hd hne p hp i hi hn B hb hx
  have hd' : d ∈ aleph1In V := g.ord ▸ hd
  have hp' : p ∈ nodes V d := nodes_eq g.ord d ▸ hp
  have hu : B ∩ paths V ∈ base V H (aleph1In V) := g.ord ▸ g.basic hb
  have hx' := mem_paths.mpr (mem_branches.mp (mark_branch hp' hd' hi hn)).1
  obtain ⟨e, he, hh⟩ := hl d hd' hne p hp' i hi hn _ hu (ZFSet.mem_inter.mpr ⟨hx, hx'⟩)
  exact ⟨e, he, fun c hc he' hpc ↦ (ZFSet.mem_inter.mp (hh c hc he' hpc)).1⟩

theorem lifting (g : Agrees V W H F (aleph1In W)) (h : Splits W F (aleph1In W)) :
    (boundary V H).Lifting (space W F) := by
  have hr := branches_eq_of_aleph1_eq g.ord
  refine ⟨hr, fun _ hp ↦ mem_paths.mpr (mem_branches.mp hp).1,
    fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1, ?_, ?_,
    fun _ hu _ hb ↦ g.mono h isOrdinal_aleph1In subset_rfl hu hb, ?_⟩
  · intro U hu
    change U ∩ paths V ∈ base V H (aleph1In V)
    exact g.ord ▸ g.basic hu
  · intro B hb
    change B ∈ base V H (aleph1In V) at hb
    exact g.lift (g.ord.symm ▸ hb)
  · intro p a x hx
    obtain ⟨hp, ha, he, hh⟩ := at_iff.mp hx
    have hy := mem_ends.mp he
    exact at_iff.mpr ⟨hr.symm ▸ hp, g.ord.symm ▸ ha,
      mem_ends.mpr ⟨mem_paths.mp (g.paths_sub (mem_paths.mpr hy.1)), hy.2⟩, hh⟩

end Agrees

end TopologyByExample.Forcing.Tracked
