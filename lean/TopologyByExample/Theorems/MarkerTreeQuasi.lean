/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkerSpace

/-!
# Quasicomponents and compact sets in the marked railway tree

The marker at any child of the root is a quasicomponent with at least two points.
No clopen set separates those points.

Every compact subspace of the tree is Hausdorff and totally disconnected, hence
zero-dimensional. If a point lay in its interior, it would have a relatively clopen
neighbourhood contained in that interior. This neighbourhood would be open in the tree
and compact, hence closed and bounded. But every nonempty clopen subset of the tree is
unbounded in the ambient norm.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set TopologicalSpace

namespace TopologyByExample.MarkerSpace

variable (Z : Type*) [TopologicalSpace Z] [IsCompletelyMetrizableSpace Z] [SeparableSpace Z]
  [Infinite Z] [TotallySeparatedSpace Z]

/-- A non-root marker contains two points that cannot be separated by clopen sets. -/
public theorem not_totallySeparated_W : ¬TotallySeparatedSpace (W Z) := by
  intro h
  have hm : 1 < ((marking Z).M [0]).ncard := by
    rw [(marking Z).ncard_M]
    exact (marking Z).two_le 0 []
  obtain ⟨x, hx, y, hy, hxy⟩ := (one_lt_ncard_iff_nontrivial_and_finite.mp hm).1
  obtain ⟨U, hU, hxU, hyU⟩ := exists_isClopen_of_totally_separated hxy
  have hq : y ∈ MarkerTree.qclass x := by rwa [(marking Z).qclass_eq_marker hx]
  exact hyU (hq U hU hxU)

/-- Every compact subset of the marked railway tree has empty interior. -/
public theorem nowhereLocallyCompact_W : NowhereLocallyCompactSpace (W Z) := by
  refine ⟨fun K hK ↦ eq_empty_iff_forall_notMem.mpr ?_⟩
  intro x hx
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let z : K := ⟨x, interior_subset hx⟩
  have hzU : z ∈ (Subtype.val : K → W Z) ⁻¹' interior K := hx
  obtain ⟨B, hB, hz, hsub⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_interior.preimage continuous_subtypeVal) hzU
  have hcl : IsClopen (Subtype.val '' B : Set (W Z)) := by
    refine ⟨(hB.isClosed.isCompact.image continuous_subtypeVal).isClosed, ?_⟩
    obtain ⟨U, hU, hUB⟩ := isOpen_induced_iff.mp hB.isOpen
    have he : Subtype.val '' B = U ∩ interior K := by
      ext y
      constructor
      · rintro ⟨w, hw, rfl⟩
        exact ⟨hUB.symm.subset hw, hsub hw⟩
      · rintro ⟨hy, hy'⟩
        exact ⟨⟨y, interior_subset hy'⟩, hUB.subset hy, rfl⟩
    rw [he]
    exact hU.inter isOpen_interior
  obtain ⟨R, hR⟩ := hK.exists_bound_of_continuousOn continuous_subtypeVal.continuousOn
  obtain ⟨_, ⟨w, _, rfl⟩, hw⟩ := exists_norm_gt Z hcl ⟨x, z, hz, rfl⟩ R
  exact (hR w.val w.property).not_gt hw

end TopologyByExample.MarkerSpace
