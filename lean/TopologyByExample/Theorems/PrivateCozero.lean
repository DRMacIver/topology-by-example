/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.CozeroComplements

/-!
# Cozero complements in a private extension

The two leaves and their original point have the same image under any
continuous real function. A dense union of cozero sets therefore contains
every point, since it contains the isolated leaves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

private theorem from_base {U : Set (PrivateExtension X)} (hu : IsCozero U) :
    expand (base ⁻¹' U) = U := by
  refine Subset.antisymm (expand_subset hu.isOpen) ?_
  rintro (x | ⟨x, i⟩) hx
  · exact hx
  obtain ⟨f, hf, he⟩ := hu
  have hs : leaf x i ⤳ base x := specializes_iff_forall_open.mpr fun _ ho hb ↦ ho.2 x hb i
  change base x ∈ U
  by_contra h
  exact (Set.ext_iff.mp he _).mp ((hs.map hf).eq.trans ((Set.ext_iff.mp he _).mpr h)) hx

/-- Cozero complementation of a private extension forces every cozero set
of the original space to be closed, and conversely. -/
theorem cozero_iff :
    CozeroComplementedSpace (PrivateExtension X) ↔ ∀ U : Set X, IsCozero U → IsClosed U := by
  constructor
  · intro h U hu
    obtain ⟨V, hv, hd, hcov⟩ := h.out _ (hu.preimage (continuous_proj (X := X)))
    have eq : Uᶜ = base ⁻¹' V := by
      ext x
      refine ⟨fun hx ↦ ?_, fun hx hy ↦ disjoint_left.mp hd
        (show base x ∈ proj ⁻¹' U from hy) hx⟩
      obtain ⟨_, rfl, hz⟩ := hcov.inter_open_nonempty _ (open_leaf x true) (singleton_nonempty _)
      have hm : leaf x true ∈ V := hz.resolve_left hx
      rw [← from_base hv] at hm
      exact hm
    rw [← isOpen_compl_iff, eq]
    exact hv.isOpen.preimage embedding.continuous
  · intro h
    have : BasicallyDisconnectedSpace (PrivateExtension X) := by
      refine ⟨fun U hu ↦ ?_⟩
      have hc : IsClosed U := by
        rw [← from_base hu]
        exact (h _ (hu.preimage embedding.continuous)).preimage continuous_proj
      rw [hc.closure_eq]
      exact hu.isOpen
    exact basicallyDisconnected_cozeroComplemented

/-- Basic disconnectedness descends from cozero complementation of the extension. -/
theorem basicallyDisconnected_of_cozero (h : CozeroComplementedSpace (PrivateExtension X)) :
    BasicallyDisconnectedSpace X := by
  refine ⟨fun U hu ↦ ?_⟩
  rw [(cozero_iff.mp h U hu).closure_eq]
  exact hu.isOpen

/-- Every singleton of a perfectly normal T₁ base is a zero set. -/
theorem discrete_of_cozero [PerfectlyNormalSpace X] [T1Space X]
    (h : CozeroComplementedSpace (PrivateExtension X)) : DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  apply isClosed_compl_iff.mp
  apply cozero_iff.mp h
  unfold IsCozero
  rw [compl_compl]
  exact isZeroSet_of_closed_perfectlyNormal isClosed_singleton

/-- On a P-space all cozero sets are closed. -/
theorem cozero_of_pSpace [PSpace X] : CozeroComplementedSpace (PrivateExtension X) := by
  apply cozero_iff.mpr
  rintro U ⟨f, hf, he⟩
  exact isOpen_compl_iff.mp (he ▸ isOpen_of_isGδ (isClosed_singleton.isGδ.preimage hf))

end TopologyByExample.PrivateExtension
