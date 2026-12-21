/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AntipodalMotion
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Convex.Topology

/-!
# Local contractibility of the space of antipodal sequences

Work in a chart of the double covering and shrink in the ambient
sequence space to an open convex neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.AntipodalSequences

private theorem local_of_embedding {Y : Type} [TopologicalSpace Y] {f : Y → ℕ → ℝ}
    (hf : IsOpenEmbedding f) : LocalHomotopy.LocalContractible Y := by
  intro x U hu
  obtain ⟨V, ⟨hv, hc⟩, hs⟩ := (LocallyConvexSpace.convex_basis (𝕜 := ℝ) (f x)).mem_iff.mp
    (hf.isOpenMap.image_mem_nhds hu)
  have hx : f x ∈ interior V := mem_interior_iff_mem_nhds.mpr hv
  have hsub : interior V ⊆ f '' U := interior_subset.trans hs
  have ho : IsOpen (f ⁻¹' interior V) := isOpen_interior.preimage hf.continuous
  refine ⟨_, ho.mem_nhds hx, ho, (preimage_mono hsub).trans ?_,
    (hf.isEmbedding.homeomorphImage _).contractibleSpace_iff.mpr ?_⟩
  · rw [preimage_image_eq _ hf.injective]
  · rw [image_preimage_eq_of_subset (hsub.trans (image_subset_range _ _))]
    exact hc.interior.contractibleSpace ⟨_, hx⟩

/-- Open convex neighbourhoods in the covering charts give a contractible basis. -/
public theorem localContractible : LocalHomotopy.LocalContractible Space := by
  intro y U hu
  obtain ⟨x, rfl⟩ := quotient_covering.surjective y
  obtain ⟨e, hx, he⟩ := quotient_covering.isCoveringMap.isLocalHomeomorph x
  rw [he] at hu ⊢
  let z : e.source := ⟨x, hx⟩
  have hp : IsOpen {v : ℕ → ℝ | v ≠ 0} := isOpen_ne_fun continuous_id continuous_const
  have hm : IsOpenEmbedding (Subtype.val : Punctured → ℕ → ℝ) :=
    hp.isOpenEmbedding_subtypeVal
  have hl := local_of_embedding (hm.comp e.open_source.isOpenEmbedding_subtypeVal)
  have hg := e.isOpenEmbedding_restrict
  obtain ⟨V, hv, ho, hs, hc⟩ := hl z _ (hg.continuous.continuousAt.preimage_mem_nhds hu)
  exact ⟨_, hg.isOpenMap.image_mem_nhds hv, hg.isOpenMap V ho, image_subset_iff.mpr hs,
    (hg.isEmbedding.homeomorphImage V).contractibleSpace_iff.mp hc⟩

/-- Each open contractible basis set is connected. -/
public theorem locallyConnected : LocallyConnectedSpace Space := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro x U hu
  obtain ⟨V, hv, ho, hs, hc⟩ := localContractible x U hu
  exact ⟨V, hs, ho, mem_of_mem_nhds hv, isConnected_iff_connectedSpace.mpr inferInstance⟩

/-- Every pair admits a simply connected neighbourhood. -/
public theorem weakLocalSimple : LocalHomotopy.WeakLocalSimple Space :=
  LocalHomotopy.simple_of_weak (LocalHomotopy.weak_of_local localContractible)

/-- The inclusion of each contractible chart neighbourhood contracts. -/
public theorem semiContractible : LocalHomotopy.SemiContractible Space :=
  LocalHomotopy.semi_of_weak (LocalHomotopy.weak_of_local localContractible)

end TopologyByExample.AntipodalSequences
