/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Operators.LeafBundle001

/-!
# The Baire property and monotone convergence in private extensions

The isolated leaves are dense. The original space is a retract via the
map that sends each leaf to its base point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

/-- Every private extension is Baire, since every dense set contains all the leaves. -/
theorem baireSpace : BaireSpace (PrivateExtension X) := by
  refine ⟨fun f _ hd ↦ dense_iff_inter_open.mpr fun U ho hU ↦ ?_⟩
  have h : ∃ x i, leaf x i ∈ U := by
    obtain ⟨a, ha⟩ := hU
    cases a with
    | base x => exact ⟨x, true, ho.2 x ha true⟩
    | leaf x i => exact ⟨x, i, ha⟩
  obtain ⟨x, i, hi⟩ := h
  refine ⟨leaf x i, hi, mem_iInter.mpr fun n ↦ ?_⟩
  obtain ⟨_, rfl, hm⟩ := (hd n).inter_open_nonempty _ (open_leaf x i) (singleton_nonempty _)
  exact hm

/-- If the private extension is a d-space, so is the original space. -/
theorem dSpace_base : DSpace (PrivateExtension X) → DSpace X :=
  fun _ ↦ dSpace_of_retract base proj embedding.continuous continuous_proj (fun _ ↦ rfl)

end TopologyByExample.PrivateExtension
