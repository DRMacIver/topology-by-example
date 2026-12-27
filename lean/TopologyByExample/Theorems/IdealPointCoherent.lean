/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealPointCompact

/-!
# Compact coherence and sequences with one nonisolated point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample

namespace AlmostDiscreteSpace

variable {X : Type*} [TopologicalSpace X]

theorem frechet_of_coherent [AlmostDiscreteSpace X] [CompactlyCoherentSpace X] :
    FrechetUrysohnSpace X := by
  obtain ⟨p, _, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases ha : x ∈ A
  · exact ⟨fun _ ↦ x, fun _ ↦ ha, tendsto_const_nhds⟩
  have he : x = p := by
    by_contra hn
    obtain ⟨y, (rfl : y = x), hy⟩ := mem_closure_iff.mp hx _ (hi x hn) rfl
    exact ha hy
  subst x
  by_contra hs
  have single (a : X) (ha : a ∈ A) : ∀ᶠ t in 𝓝 p, t ≠ a := by
    by_contra hn
    refine hs ⟨fun _ ↦ a, fun _ ↦ ha, tendsto_def.mpr ?_⟩
    intro U hu
    have h : a ∈ U := by_contra fun h ↦ hn
      (mem_of_superset hu (fun _ ht e ↦ h (e ▸ ht)))
    exact Eventually.of_forall fun _ ↦ h
  have hc : IsClosed A := by
    apply (CompactlyCoherentSpace.isClosed_iff A).mpr
    intro K hk
    have hf : (K ∩ A).Finite := by
      by_contra h
      let e := (show (K ∩ A).Infinite from h).natEmbedding
      exact hs ⟨fun n ↦ (e n).val, fun n ↦ (e n).property.2, tendsto_of_injective hi hk
        (Subtype.val_injective.comp e.injective) (fun i ↦ (e i).property.1)⟩
    have h' : IsClosed (K ∩ A) := by
      apply isOpen_compl_iff.mp
      refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
      by_cases he : z = p
      · subst z
        have h := (eventually_all_finite hf).mpr fun a ha ↦ single a ha.2
        exact h.mono fun t ht hm ↦ ht t hm rfl
      exact mem_of_superset ((hi z he).mem_nhds rfl) (singleton_subset_iff.mpr hz)
    simpa [preimage_inter] using h'.preimage (continuous_subtypeVal (p := (· ∈ K)))
  exact ha (hc.closure_eq ▸ hx)

end AlmostDiscreteSpace

end TopologyByExample
