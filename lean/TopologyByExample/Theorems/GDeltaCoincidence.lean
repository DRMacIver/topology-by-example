/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.K2Sequential
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Coincidence sets at countable pseudocharacter

Test the sequentially closed diagonal by maps from compact Hausdorff spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CompactTests

/-- For spaces with Gδ points, unique sequential limits suffice for k₂-Hausdorffness. -/
theorem k2h_of_gdeltaPoints {X : Type*} [TopologicalSpace X] [h : UniqueSequentialLimitsSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : KTwoHausdorff X := by
  have hp (p : X × X) : IsGδ ({p} : Set (X × X)) := by
    have he : {p} = Prod.fst ⁻¹' {p.1} ∩ Prod.snd ⁻¹' {p.2} := by
      ext q
      exact Prod.ext_iff
    rw [he]
    exact ((hg _).preimage continuous_fst).inter ((hg _).preimage continuous_snd)
  have hd : IsSeqClosed (diagonal X) := by
    intro u p hu ht
    have he : (fun n ↦ (u n).1) = fun n ↦ (u n).2 := funext hu
    exact h.eq_of_tendsto ht.fst_nhds (he.symm ▸ ht.snd_nhds)
  constructor
  intro K _ _ _ f g hf hg
  exact isClosed_preimage_of_isSeqClosed_of_gdeltaPoints (hf.prodMk hg) hp hd

end TopologyByExample.CompactTests
