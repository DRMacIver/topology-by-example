/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroCompactTests
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.TinyBundle031
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers

/-!
# Restrictions on compactly coherent F-spaces

A compact subspace mapping continuously onto the Stone–Čech compactification
of the naturals obstructs several hereditary properties. In its absence
compact tests force all cozero sets to be closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.FSpace

universe u

variable {X : Type u} [TopologicalSpace X] [FSpace X] [CompactlyCoherentSpace X]

/-- Each of these four bounds prevents a compact subspace from mapping onto
the Stone–Čech compactification of the naturals, forcing cozero sets to be closed. -/
theorem closed_of_kOne
    (h : #X < 2 ^ 𝔠 ∨ CountablyTightSpace X ∨ CountableSpread X ∨ CompletelyNormalSpace X)
    {U : Set X} (hu : IsCozero U) : IsClosed U := by
  by_contra hn
  obtain ⟨S, hk, q, hq, hs⟩ := surjection_of_not_closed hu hn
  have := isCompact_iff_compactSpace.mp hk
  rcases h with h | ht | hd | hc
  · have hle : lift.{u} #(Ultrafilter ℕ) ≤ lift.{0} #X :=
      lift_mk_le'.mpr ⟨⟨Subtype.val ∘ Function.surjInv hs,
        Subtype.val_injective.comp (Function.injective_surjInv hs)⟩⟩
    rw [UltrafilterCardinalities.stoneCech, lift_power, lift_ofNat, lift_continuum,
      lift_uzero] at hle
    exact hle.not_gt h
  · have : CountablyTightSpace S :=
      CompactHausdorff.countablyTightSpace_of_embedding IsEmbedding.subtypeVal
    have : ContainsBetaNat (Ultrafilter ℕ) := ⟨id, IsEmbedding.id⟩
    exact CompactHausdorff.containsBetaNat_not_countablyTight
      (CompactHausdorff.countablyTightSpace_of_continuous_surjective_compact_t2 hq hs)
  · have : CountableSpread S := countableSpread_of_embedding IsEmbedding.subtypeVal
    obtain ⟨D, hD, hlarge⟩ := StoneCechNaturals.exists_discreteTopology_continuum_le_mk
    have his := isDiscrete_iff_forall_mem_exists_isOpen.mp
      (isDiscrete_iff_discreteTopology.mpr hD)
    choose V ho hv using fun d : D ↦ his d.val d.property
    choose y hy using fun d : D ↦ hs d.val
    have hn : Countable D := by
      refine CountableSpread.countable_index y (fun d ↦ q ⁻¹' V d)
        (fun d ↦ (ho d).preimage hq) fun i j ↦ ?_
      rw [mem_preimage, hy]
      constructor
      · intro hj
        have hj' : j.val ∈ V i ∩ D := ⟨hj, j.property⟩
        rw [hv] at hj'
        exact (Subtype.ext (mem_singleton_iff.mp hj')).symm
      · rintro rfl
        have hi : i.val ∈ V i ∩ D := by rw [hv]; exact mem_singleton _
        exact hi.1
    exact aleph0_lt_continuum.not_ge (hlarge.trans (mk_le_aleph0_iff.mpr hn))
  exact StoneCechNaturals.not_completelyNormalSpace
    (CompactHausdorff.completelyNormal_of_continuous_surjective_compact_t2 hq hs)

private theorem basicallyDisconnected_of_kOne
    (h : #X < 2 ^ 𝔠 ∨ CountablyTightSpace X ∨ CountableSpread X ∨ CompletelyNormalSpace X) :
    BasicallyDisconnectedSpace X := by
  constructor
  intro U hu
  rw [(closed_of_kOne h hu).closure_eq]
  exact hu.isOpen

/-- A compactly coherent F-space of cardinality less than two to the
continuum is basically disconnected. -/
theorem basicallyDisconnected_of_kOne_small (h : #X < 2 ^ 𝔠) :
    BasicallyDisconnectedSpace X :=
  basicallyDisconnected_of_kOne (.inl h)

/-- A compactly coherent F-space of cardinality less than two to the
continuum has open components. -/
theorem openComponents_of_kOne_small (h : #X < 2 ^ 𝔠) :
    LocalHomotopy.OpenComponents X :=
  openComponents_of_closed_cozero fun _ ↦ closed_of_kOne (.inl h)

/-- A countably tight compactly coherent F-space is basically disconnected. -/
theorem basicallyDisconnected_of_kOne_tight [CountablyTightSpace X] :
    BasicallyDisconnectedSpace X :=
  basicallyDisconnected_of_kOne (.inr (.inl inferInstance))

/-- A countably tight compactly coherent F-space has open components. -/
theorem openComponents_of_kOne_tight [CountablyTightSpace X] :
    LocalHomotopy.OpenComponents X :=
  openComponents_of_closed_cozero fun _ ↦ closed_of_kOne (.inr (.inl inferInstance))

/-- A compactly coherent F-space of countable spread is basically disconnected. -/
theorem basicallyDisconnected_of_kOne_spread [CountableSpread X] :
    BasicallyDisconnectedSpace X :=
  basicallyDisconnected_of_kOne (.inr (.inr (.inl inferInstance)))

/-- A compactly coherent F-space of countable spread has open components. -/
theorem openComponents_of_kOne_spread [CountableSpread X] :
    LocalHomotopy.OpenComponents X :=
  openComponents_of_closed_cozero fun _ ↦ closed_of_kOne (.inr (.inr (.inl inferInstance)))

/-- A completely normal compactly coherent F-space is basically disconnected. -/
theorem basicallyDisconnected_of_kOne_completelyNormal [CompletelyNormalSpace X] :
    BasicallyDisconnectedSpace X :=
  basicallyDisconnected_of_kOne (.inr (.inr (.inr inferInstance)))

/-- A completely normal compactly coherent F-space has open components. -/
theorem openComponents_of_kOne_completelyNormal [CompletelyNormalSpace X] :
    LocalHomotopy.OpenComponents X :=
  openComponents_of_closed_cozero fun _ ↦ closed_of_kOne (.inr (.inr (.inr inferInstance)))

/-- A pseudoradial compactly coherent F-space has open components. -/
theorem openComponents_of_kOne_pseudoradial [RadialMore.Pseudo X] :
    LocalHomotopy.OpenComponents X :=
  openComponents_of_closed_cozero fun _ ↦ closed_of_pseudoradial

end TopologyByExample.FSpace
