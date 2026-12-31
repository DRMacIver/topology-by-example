/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTipTree
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.DowkerTransfers
public import TopologyByExample.Theorems.CountableKernels
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# The closed ordinal and ray subspaces of the tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalTipTree

noncomputable section

open scoped unitInterval
open EndTree

theorem tip_closed : IsClosedEmbedding tip := by
  refine .of_continuous_injective_isClosedMap continuous_tip tip_injective ?_
  intro A hA
  refine (isClosed_iff _).mpr ⟨by rwa [tip_injective.preimage_image],
    fun a ↦ Set.Subsingleton.isClosed ?_⟩
  rintro s ⟨b, _, hb⟩ t ⟨c, _, hc⟩
  exact (tip_eq hb).2.symm.trans (tip_eq hc).2

theorem ray_closed (a : OmegaOne) : IsClosedEmbedding (ray a) := by
  refine .of_continuous_injective_isClosedMap (continuous_ray a) (ray_injective a) ?_
  intro A hA
  refine (isClosed_iff _).mpr ⟨Set.Subsingleton.isClosed ?_, fun b ↦ ?_⟩
  · rintro b ⟨s, _, hs⟩ c ⟨t, _, ht⟩
    exact (tip_eq hs.symm).1.trans (tip_eq ht.symm).1.symm
  · have cpt (d : OmegaOne) : Continuous fun t : I ↦ pt (code d) t :=
      continuous_pt.comp (continuous_const.prodMk continuous_id)
    have eq : ray b ⁻¹' (ray a '' A) =
        (fun t ↦ pt (code b) t) ⁻¹' ((fun t ↦ pt (code a) t) '' A) := by
      ext t
      simp only [mem_preimage, mem_image, ray_eq_iff, pt_eq_iff]
    rw [eq]
    exact (hA.isCompact.image (cpt a)).isClosed.preimage (cpt b)

/-- The tips are a closed copy of the countable ordinals, and every ray is a closed arc. -/
theorem closed_copies : IsClosedEmbedding tip ∧ ∀ a, IsClosedEmbedding (ray a) :=
  ⟨tip_closed, ray_closed⟩

/-- Closedness can be tested in the closed first-countable Hausdorff pieces. -/
theorem stronglyKC : StronglyKCSpace Space := by
  constructor
  intro A hA
  have key {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] [T2Space Y]
      {f : Y → Space} (hf : IsClosedEmbedding f) : IsClosed (f ⁻¹' A) := by
    apply isClosed_of_closure_subset
    intro y hy
    obtain ⟨s, hs, hc⟩ := mem_closure_iff_seq_limit.mp hy
    obtain ⟨z, hz, k, hk, ht⟩ :=
      (isCountablyCompact_preimage_of_isProperMap hA hf.isProperMap).isSeqCompact hs
    rwa [tendsto_nhds_unique (hc.comp hk.tendsto_atTop) ht]
  exact (isClosed_iff A).mpr ⟨key tip_closed, fun a ↦ key (ray_closed a)⟩

theorem not_vanDouwen : ¬VanDouwenDSpace Space := fun h ↦ OmegaOne.not_compactSpace
  ((h.of_closedEmbedding tip_closed).compact_of_limitPointCompact
    limitPointCompact_of_countablyCompactSpace)

theorem unique_limits : UniqueSequentialLimitsSpace Space := by
  have := stronglyKC
  have := kc_of_stronglyKC (X := Space)
  exact uniqueSequentialLimitsSpace_of_kcSpace

instance : T1Space Space := by
  have := unique_limits
  exact t1Space_of_uniqueSequentialLimitsSpace

end

end TopologyByExample.OrdinalTipTree
