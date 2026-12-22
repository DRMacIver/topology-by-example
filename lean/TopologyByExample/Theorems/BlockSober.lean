/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BlockCoherent
public import TopologyByExample.Theorems.LimitSober

/-!
# Quasi-sobriety of block labellings

A greatest limit of an ultrafilter whose limits form an irreducible closed
set is a generic point of that set. The covering charts transfer the result
from words to orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CompactBlocks

variable {G : Type*} [Finite G]

/-- Every irreducible closed set of block labellings has a generic point. -/
theorem total_quasiSober : QuasiSober (Total G) :=
  quasiSober_of_limit fun _ _ h ↦ greatest_limit h

/-- Open covering charts transfer quasi-sobriety to the space of orbits. -/
theorem quasiSober [Group G] : QuasiSober (Space G) := by
  have : QuasiSober (Total G) := total_quasiSober
  have hq := quotient_covering (G := G)
  let e := hq.isLocalHomeomorph.localInverseAt
  have hc : ⋃ x, (e x).source = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨x, rfl⟩ := hq.surjective y
    exact mem_iUnion.mpr ⟨x, hq.isLocalHomeomorph.apply_self_mem_localInverseAt_source⟩
  apply (IsOpenCover.of_sets (fun x ↦ (e x).open_source) hc).quasiSober_iff_forall.mpr
  intro x
  have : QuasiSober (e x).target := (e x).open_target.isOpenEmbedding_subtypeVal.quasiSober
  exact (e x).toHomeomorphSourceTarget.isOpenEmbedding.quasiSober

end TopologyByExample.CompactBlocks
