/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.KCSquare

/-!
# Weak local compactness and the KC square property

The diagonal image of a compact neighbourhood of one point is closed in the square.
Its complement gives disjoint neighbourhoods of this point and any other point.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample

/-- A weakly locally compact space with KC square is Hausdorff. -/
theorem t2Space_of_weaklyLocallyCompactSpace_of_kcSquare {X : Type*} [TopologicalSpace X]
    [WeaklyLocallyCompactSpace X] [h : KCSquare X] : T2Space X := by
  apply t2Space_iff_nhds.mpr
  intro x y hxy
  obtain ⟨K, hK, hx⟩ := exists_compact_mem_nhds x
  have hd : IsClosed (Function.diag '' K) :=
    KCSpace.isClosed_of_isCompact (self := h.kc) _ (hK.image (continuous_id.prodMk continuous_id))
  have hmem : (x, y) ∈ (Function.diag '' K)ᶜ := by
    rintro ⟨z, _, he⟩
    exact hxy ((congrArg Prod.fst he).symm.trans (congrArg Prod.snd he))
  obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.mp (hd.isOpen_compl.mem_nhds hmem)
  refine ⟨U ∩ K, Filter.inter_mem hU hx, V, hV, Set.disjoint_left.mpr ?_⟩
  exact fun z hz hzV ↦ hUV (a := (z, z)) ⟨hz.1, hzV⟩ ⟨z, hz.2, rfl⟩

end TopologyByExample
