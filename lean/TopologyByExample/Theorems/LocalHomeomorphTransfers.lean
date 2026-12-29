/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.IsLocalHomeomorph
public import Mathlib.Topology.Sober
import Mathlib.Tactic.TypeStar

/-!
# Local properties of the target of a local homeomorphism

The domains of the local inverses cover the target when the map is surjective.
Each is homeomorphic to an open subspace of the source.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace

namespace IsLocalHomeomorph

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- The image of a T₀ space under a surjective local homeomorphism is T₀. -/
theorem t0Space [T0Space X] (hf : IsLocalHomeomorph f) (hs : Surjective f) : T0Space Y := by
  refine T0Space.of_open_cover fun y ↦ ?_
  obtain ⟨x, rfl⟩ := hs y
  let e := hf.localInverseAt x
  exact ⟨e.source, hf.apply_self_mem_localInverseAt_source, e.open_source,
    e.toHomeomorphSourceTarget.symm.t0Space⟩

/-- Quasi-sobriety descends along surjective local homeomorphisms. -/
theorem quasiSober [QuasiSober X] (hf : IsLocalHomeomorph f) (hs : Surjective f) :
    QuasiSober Y := by
  let e := hf.localInverseAt
  have hc : ⋃ x, (e x).source = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨x, rfl⟩ := hs y
    exact mem_iUnion.mpr ⟨x, hf.apply_self_mem_localInverseAt_source⟩
  apply (IsOpenCover.of_sets (fun x ↦ (e x).open_source) hc).quasiSober_iff_forall.mpr
  intro x
  have : QuasiSober (e x).target := (e x).open_target.isOpenEmbedding_subtypeVal.quasiSober
  exact (e x).toHomeomorphSourceTarget.isOpenEmbedding.quasiSober

end IsLocalHomeomorph
