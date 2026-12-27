/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Arc

/-!
# An arc in every cut

The full lifts of the vertical intervals are compact connected sets
joining the chosen levels. Thus every closed cut between these levels
has a shadow which is one of our transversals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval

/-- The full level set at height `t` in the resolution. -/
def slice (t : I) : Set Space := level ⁻¹' {t}

theorem closed_slice (t : I) : IsClosed (slice t) :=
  isClosed_singleton.preimage level.continuous

theorem disjoint_slices : Disjoint (slice low) (slice high) :=
  (disjoint_singleton.mpr low_lt_high.ne).preimage level

/-- A cut meets all compact connected sets joining the two levels. -/
def Hits (H : Set Space) : Prop :=
  ∀ K : Set Space, IsCompact K → IsConnected K →
    (K ∩ slice low).Nonempty → (K ∩ slice high).Nonempty → (K ∩ H).Nonempty

theorem shadow_meets_vertical {H : Set Space} (h : Hits H) (c : Codes) :
    ∃ t ∈ Icc low high, (c, t) ∈ shadow H := by
  let V := Graph.vertical c (Icc low high)
  have hk : IsCompact (resolve '' V) :=
    (Graph.compact_vertical c isClosed_Icc).image resolve.continuous
  have hc : IsConnected (resolve '' V) :=
    (Graph.connected_vertical c isClosed_Icc (isConnected_Icc low_lt_high.le)).image _
      resolve.continuous.continuousOn
  have he (t) (ht : t ∈ Icc low high) : (resolve '' V ∩ slice t).Nonempty := by
    obtain ⟨z, hz, he⟩ := Graph.exists_above c t
    exact ⟨resolve z, ⟨z, ⟨hz, he.symm ▸ ht⟩, rfl⟩, he⟩
  obtain ⟨_, ⟨z, hz, rfl⟩, hz'⟩ :=
    h _ hk hc (he low (left_mem_Icc.mpr low_lt_high.le))
      (he high (right_mem_Icc.mpr low_lt_high.le))
  exact ⟨Graph.height z, hz.2, resolve z, hz', congrArg (fun d ↦ point d (Graph.height z)) hz.1⟩

/-- Every closed cut between the two levels of the resolution contains
a subspace homeomorphic to the unit interval. -/
theorem arc_in_cut {H : Set Space} (h : Hits H) (hc : IsClosed H) :
    ∃ K : Set Space, K ⊆ H ∧ Nonempty (K ≃ₜ I) :=
  contains_arc (j := ⟨shadow H, closed_shadow hc, shadow_meets_vertical h⟩)
    hc Subset.rfl

theorem continuum_in_cut {H : Set Space} (h : Hits H) (hc : IsClosed H) :
    ∃ K : Set Space, K ⊆ H ∧ IsCompact K ∧ IsConnected K ∧ K.Nontrivial := by
  obtain ⟨K, hk, ⟨e⟩⟩ := arc_in_cut h hc
  exact ⟨K, hk, isCompact_iff_compactSpace.mpr (e.symm.surjective.compactSpace e.symm.continuous),
    isConnected_iff_connectedSpace.mpr (e.connectedSpace_iff.mpr inferInstance),
    ⟨_, (e.symm 0).property, _, (e.symm 1).property,
      fun he ↦ zero_ne_one (e.symm.injective (Subtype.ext he))⟩⟩

end TopologyByExample.SnakeDg
