/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin007
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Paths in a Gδ set with connected traces

Suppose each sufficiently small basic open set meets a given set in a connected
set. Then the same holds on connected open sets. For a Gδ in a completely
metrizable space, local connectedness of the trace gives local path connectedness
directly in a compatible complete metric.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.Crossing

variable {Y : Type*} [TopologicalSpace Y] {V S : Set Y} {b : Set (Set Y)}

/-- Connected traces on a basis glue to a connected trace on a connected open set. -/
theorem isConnected_of_connected_basis_trace (ho : IsOpen V) (hc : IsConnected V)
    (hb : IsTopologicalBasis b) (h : ∀ U ∈ b, U ⊆ V → IsConnected (U ∩ S)) :
    IsConnected (V ∩ S) := by
  have hit : ∀ U : Set Y, U ⊆ V → IsOpen U → U.Nonempty → (U ∩ S).Nonempty := by
    rintro U hUV hU ⟨x, hx⟩
    obtain ⟨W, hW, -, hWU⟩ := hb.exists_subset_of_mem_open hx hU
    exact (h W hW (hWU.trans hUV)).nonempty.mono (inter_subset_inter_left S hWU)
  refine ⟨hit V Subset.rfl ho hc.nonempty, ?_⟩
  rintro A B ha hb' hcover ⟨x, hx, hxa⟩ ⟨y, hy, hyb⟩
  by_contra hdis
  let extend (D : Set Y) := interior (D ∪ Sᶜ)
  have cov : V ⊆ extend A ∪ extend B := by
    intro z hz
    obtain ⟨U, hUb, hzU, hUV⟩ := hb.exists_subset_of_mem_open hz ho
    have hu := hb.isOpen hUb
    have hs : U ∩ S ⊆ A ∪ B := fun w hw ↦ hcover ⟨hUV hw.1, hw.2⟩
    by_cases hA : ((U ∩ S) ∩ A).Nonempty
    · left
      refine interior_maximal ?_ hu hzU
      intro w hw
      by_cases hwS : w ∈ S
      · left
        rcases hs ⟨hw, hwS⟩ with hwA | hwB
        · exact hwA
        obtain ⟨u, hu', huAB⟩ :=
          (h U hUb hUV).isPreconnected A B ha hb' hs hA ⟨w, ⟨hw, hwS⟩, hwB⟩
        exact (hdis ⟨u, ⟨hUV hu'.1, hu'.2⟩, huAB⟩).elim
      · exact Or.inr hwS
    · right
      refine interior_maximal ?_ hu hzU
      intro w hw
      by_cases hwS : w ∈ S
      · exact Or.inl ((hs ⟨hw, hwS⟩).resolve_left fun hwA ↦ hA ⟨w, ⟨hw, hwS⟩, hwA⟩)
      · exact Or.inr hwS
  have hh := hc.isPreconnected (extend A) (extend B) isOpen_interior isOpen_interior cov
    ⟨x, hx.1, interior_maximal subset_union_left ha hxa⟩
    ⟨y, hy.1, interior_maximal subset_union_left hb' hyb⟩
  obtain ⟨z, ⟨hzV, hza, hzb⟩, hzS⟩ :=
    hit _ inter_subset_left (ho.inter (isOpen_interior.inter isOpen_interior)) hh
  exact hdis ⟨z, ⟨hzV, hzS⟩, (interior_subset hza).resolve_right (fun hn ↦ hn hzS),
    (interior_subset hzb).resolve_right (fun hn ↦ hn hzS)⟩

/-- Traces of a basis that are preconnected inside an open set yield local
connectedness of its trace. -/
theorem locallyConnectedSpace_of_preconnected_basis_trace (ho : IsOpen V)
    (hb : IsTopologicalBasis b) (h : ∀ U ∈ b, U ⊆ V → IsPreconnected (U ∩ S)) :
    LocallyConnectedSpace (V ∩ S : Set Y) := by
  refine locallyConnectedSpace_of_connected_bases
    (fun _ U ↦ (Subtype.val : (V ∩ S : Set Y) → Y) ⁻¹' U)
    (fun x U ↦ (U ∈ b ∧ x.val ∈ U) ∧ U ⊆ V) (fun x ↦ ?_) (fun x U hu ↦ ?_)
  · rw [IsInducing.subtypeVal.nhds_eq_comap]
    exact hb.nhds_hasBasis.restrict_subset (ho.mem_nhds x.property.1) |>.comap _
  · rw [← IsInducing.subtypeVal.isPreconnected_image, image_preimage_eq_inter_range,
      Subtype.range_val, ← inter_assoc, inter_eq_self_of_subset_left hu.2]
    exact h U hu.1.1 hu.2

/-- In a completely metrizable space a Gδ meeting each basic open inside
a connected open set in a connected set joins any two points of that trace. -/
theorem joinedIn_of_connected_basis_trace [IsCompletelyMetrizableSpace Y]
    (ho : IsOpen V) (hc : IsConnected V) (hg : IsGδ S) (hb : IsTopologicalBasis b)
    (h : ∀ U ∈ b, U ⊆ V → IsConnected (U ∩ S)) {x y : Y} (hx : x ∈ V ∩ S)
    (hy : y ∈ V ∩ S) : JoinedIn (V ∩ S) x y := by
  have := (ho.isGδ.inter hg).isCompletelyMetrizableSpace
  have := locallyConnectedSpace_of_preconnected_basis_trace ho hb
    (fun U hu huv ↦ (h U hu huv).isPreconnected)
  have : LocallyPathConnectedSpace (V ∩ S : Set Y) :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have := isConnected_iff_connectedSpace.mp (isConnected_of_connected_basis_trace ho hc hb h)
  exact (isPathConnected_iff_pathConnectedSpace.mpr
    PathConnectedSpace.of_locallyPathConnectedSpace).joinedIn x hx y hy

end TopologyByExample.Crossing
