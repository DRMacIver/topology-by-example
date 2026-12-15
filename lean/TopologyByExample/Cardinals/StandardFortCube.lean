/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardMixedProducts
public import TopologyByExample.Theorems.MediumCluster2MainClosures
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Countable π-character in the deleted Fort cube

The Fréchet–Urysohn property gives a countable set witnessing any
closure membership. Applied to the dense isolated points this gives
a countable local π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Spaces.DeletedFortCube

theorem deletedFort_piCharacter_le_aleph0 : piCharacter Space ≤ ℵ₀ := by
  have : FrechetUrysohnSpace Space := frechetUrysohnSpace
  apply deletedFort_piCharacter.trans
  rw [tightness_le_iff le_rfl]
  intro A x hx
  obtain ⟨f, hm, ht⟩ := mem_closure_iff_seq_limit.mp hx
  exact ⟨range f, range_subset_iff.mpr hm, mk_range_le.trans_eq mk_nat,
    mem_closure_of_tendsto ht (Filter.Eventually.of_forall (fun _ ↦ mem_range_self _))⟩

assert_standard_axioms deletedFort_piCharacter_le_aleph0

end TopologyByExample.Cardinals.Standard
