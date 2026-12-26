/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Route
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Contractible neighbourhoods of compact subsets of the punctured gate space

Each region admitting a common final label contracts to the end of
the trunk. The interiors of these regions eventually contain every
subset whose radius is bounded away from zero, including every compact
subset of the puncture. In particular each point of the puncture has
a contractible neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.GateSpace

open Gate UnstablePoint

variable {B : Type} [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B]
  [Nonempty B] {π : C(B, Parameters)}

namespace Room

variable (π : C(B, Parameters)) (k : ℕ)

private def endPoint : region π k := by
  let a := trunkRaw π (Classical.arbitrary B) 1 (right_mem_Icc.mpr zero_le_one)
  have h : Fits k a :=
    ⟨fun h ↦ (lt_irrefl (1 : ℝ) h).elim, fun _ h ↦ (lt_irrefl (1 : ℝ) h).elim⟩
  have hp : 0 < a.r := zero_lt_one
  exact ⟨⟨place a, (radius_pos_iff _).mp (hp.trans_eq (radius_place _).symm)⟩,
    h.of_place hp⟩

/-- A single region of compatible labels contracts within itself. -/
theorem contractible : ContractibleSpace (region π k) := by
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨endPoint π k, ⟨{
    toFun := deformation
    continuous_toFun := continuous_deformation π k
    map_zero_left := fun x ↦ ?_
    map_one_left := fun x ↦ ?_ }⟩⟩
  · exact Subtype.ext (Subtype.ext (x.property.route_zero.trans (place_raw x.val.val)))
  · exact Subtype.ext (Subtype.ext x.property.route_one)

end Room

/-- Every subset of the puncture lying at radii bounded away from zero
has a contractible neighbourhood within the puncture. -/
theorem contractible_neighbourhood_of_bounded {K : Set (Punctured (apex π))} {δ : ℝ}
    (hd : 0 < δ) (h : ∀ x ∈ K, δ ≤ radius x.val) :
    ∃ V : Set (Punctured (apex π)), K ⊆ interior V ∧ ContractibleSpace V := by
  obtain ⟨k, hk⟩ := Room.bounded hd h
  exact ⟨_, hk, Room.contractible π k⟩

/-- Compact subsets of the puncture have contractible neighbourhoods. -/
theorem contractible_neighbourhood_of_compact {K : Set (Punctured (apex π))} (hk : IsCompact K) :
    ∃ V : Set (Punctured (apex π)), K ⊆ interior V ∧ ContractibleSpace V := by
  obtain ⟨k, h⟩ := Room.compact hk
  exact ⟨_, h, Room.contractible π k⟩

/-- Each point has a contractible neighbourhood after the apex is removed. -/
theorem puncture_weakLocalContractible (π : C(B, Parameters)) :
    LocalHomotopy.WeakLocalContractible (Punctured (apex π)) := by
  intro x
  obtain ⟨V, hv, hc⟩ := contractible_neighbourhood_of_compact (isCompact_singleton (x := x))
  exact ⟨V, mem_interior_iff_mem_nhds.mp (hv (mem_singleton x)), hc⟩

end TopologyByExample.GateSpace
