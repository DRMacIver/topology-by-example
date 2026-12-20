/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibreChain.Compact
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Bases

/-!
# Connectedness and neighbourhoods for finite chains

Within an open set, the top section over a connected part of the
projection is connected and dense in the corresponding part of the
open set. This gives local connectedness. For a T₁ base a neighbourhood
basis lifts by cutting off the lower points in just the given fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FibreChain

variable {X : Type} [TopologicalSpace X] {n : X → ℕ}

/-- Projection and the dense top section transfer preconnectedness in
opposite directions. -/
theorem preconnectedSpace_iff : PreconnectedSpace (Space n) ↔ PreconnectedSpace X :=
  ⟨fun _ ↦ (isOpenQuotientMap_base (n := n)).surjective.denseRange.preconnectedSpace
    continuous_base, fun _ ↦ denseRange_top.preconnectedSpace continuous_top⟩

/-- Replacing points by finite chains preserves and reflects connectedness. -/
theorem connectedSpace_iff : ConnectedSpace (Space n) ↔ ConnectedSpace X := by
  refine ⟨fun _ ↦ (isOpenQuotientMap_base (n := n)).surjective.connectedSpace continuous_base,
    fun h ↦ ?_⟩
  have : PreconnectedSpace (Space n) := preconnectedSpace_iff.mpr h.toPreconnectedSpace
  exact ⟨h.toNonempty.map (top n)⟩

/-- The part of an open set lying over a connected subset of its
projection is connected. -/
theorem isConnected_inter_preimage {V : Set (Space n)} {U : Set X}
    (hv : IsOpen V) (hu : IsConnected U) (h : U ⊆ Space.base '' V) :
    IsConnected (V ∩ Space.base ⁻¹' U) := by
  rw [image_base_eq_preimage_top (IsOpen.isSaturated hv)] at h
  apply (hu.image _ continuous_top.continuousOn).subset_closure
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨h hx, hx⟩
  rintro z ⟨_, hz⟩
  exact (specializes_top z).mem_closed isClosed_closure
    (subset_closure (mem_image_of_mem (top n) hz))

/-- Local connectedness transfers along the projection in both directions. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (Space n) ↔ LocallyConnectedSpace X := by
  have hp := (isOpenQuotientMap_base (n := n)).isQuotientMap.isCoinducing
  refine ⟨fun _ ↦ hp.locallyConnectedSpace,
    fun h ↦ locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr ?_⟩
  intro z S hs
  obtain ⟨V, hvs, hv, hz⟩ := mem_nhds_iff.mp hs
  obtain ⟨U, hu, ho, hx, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h
    z.base _ ((open_base _ hv).mem_nhds (mem_image_of_mem _ hz))
  exact ⟨_, inter_subset_left.trans hvs, hv.inter (ho.preimage continuous_base), ⟨hz, hx⟩,
    isConnected_inter_preimage hv hc hu⟩

/-- An isolated point projects to one. Conversely, the top of a fibre
over an isolated point is isolated. -/
theorem hasIsolatedPoint_iff : HasIsolatedPoint (Space n) ↔ HasIsolatedPoint X := by
  constructor
  · rintro ⟨⟨z, hz⟩⟩
    exact ⟨⟨z.base, by simpa using open_base _ hz⟩⟩
  rintro ⟨⟨x, hx⟩⟩
  refine ⟨⟨top n x, isOpen_iff.mpr ⟨?_, ?_⟩⟩⟩
  · intro y i j hij hi
    change (⟨y, i⟩ : Space n) = ⟨x, Fin.last _⟩ at hi
    cases hi
    rw [le_antisymm (Fin.le_last j) hij]
    rfl
  rintro _ (rfl : _ = top n x)
  exact ⟨{x}, hx, rfl, fun _ hw hn ↦ (hn hw).elim⟩

/-- A neighbourhood basis upstairs is obtained from the one downstairs
by removing all points strictly below the chosen point of the fibre. -/
theorem nhds_eq [T1Space X] (z : Space n) :
    𝓝 z = comap Space.base (𝓝 z.base) ⊓
      𝓟 {w : Space n | w.base ≠ z.base ∨ z.level.val ≤ w.level.val} := by
  refine le_antisymm (le_inf (map_le_iff_le_comap.mp continuous_base.continuousAt)
    (le_principal_iff.mpr ((isOpen_cut z.base z.level).mem_nhds (Or.inr le_rfl)))) ?_
  intro S hs
  obtain ⟨V, hvs, hv, hz⟩ := mem_nhds_iff.mp hs
  obtain ⟨U, hu, hx, h⟩ := (isOpen_iff.mp hv).2 z hz
  refine mem_inf_principal.mpr (mem_comap.mpr ⟨U, hu.mem_nhds hx, ?_⟩)
  rintro w hw (hne | hle)
  · exact hvs (h w hw hne)
  by_cases he : w.base = z.base
  · rcases z with ⟨x, i⟩
    rcases w with ⟨y, j⟩
    change y = x at he
    subst y
    exact hvs ((isOpen_iff.mp hv).1 x i j hle hz)
  exact hvs (h w hw he)

/-- For a T₁ base, finite chains preserve and reflect first countability. -/
theorem firstCountableTopology_iff [T1Space X] :
    FirstCountableTopology (Space n) ↔ FirstCountableTopology X := by
  constructor
  · intro _
    have h : Function.LeftInverse Space.base (top n) := fun _ ↦ rfl
    exact (h.isEmbedding continuous_base continuous_top).firstCountableTopology
  intro _
  constructor
  intro z
  rw [nhds_eq z]
  infer_instance

end TopologyByExample.FibreChain
