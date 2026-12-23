/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Products of locally compact and compactly coherent spaces

The product of a locally compact space and a compactly coherent space is compactly coherent.
No separation is assumed. Local compactness means that each point has a neighbourhood base of
compact sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped Set.Notation

namespace TopologyByExample.CompactTests

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A set with closed traces on compact subsets has closed preimages in compact spaces. -/
private theorem isClosed_preimage_of_traces {A : Set Y}
    (h : ∀ K, IsCompact K → IsClosed (K ↓∩ A)) [CompactSpace X] {f : X → Y}
    (hf : Continuous f) : IsClosed (f ⁻¹' A) :=
  (h (range f) (isCompact_range hf)).preimage (hf.codRestrict mem_range_self)

/-- The product of a locally compact space and a compactly coherent space is compactly coherent. -/
theorem coherent_prod [LocallyCompactSpace X] [CompactlyCoherentSpace Y] :
    CompactlyCoherentSpace (X × Y) := by
  refine .of_isClosed fun A h ↦ isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
  rintro ⟨x, y⟩ hxy
  have hs : IsClosed ((fun u : X ↦ (u, y)) ⁻¹' A) := by
    refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hK ↦ ?_
    have := isCompact_iff_compactSpace.mp hK
    exact isClosed_preimage_of_traces h (f := fun u : K ↦ (u.val, y)) (by fun_prop)
  obtain ⟨L, hL, hsub, hc⟩ := local_compact_nhds (hs.isOpen_compl.mem_nhds hxy)
  have := isCompact_iff_compactSpace.mp hc
  have hB : IsClosed {v : Y | ∃ u ∈ L, (u, v) ∈ A} := by
    refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hK ↦ ?_
    have := isCompact_iff_compactSpace.mp hK
    have hp := isClosed_preimage_of_traces h
      (f := fun p : L × K ↦ (p.1.val, p.2.val)) (by fun_prop)
    convert isClosedMap_snd_of_compactSpace _ hp
    ext v
    simp
  filter_upwards [prod_mem_nhds hL (hB.isOpen_compl.mem_nhds fun ⟨u, hu, hA⟩ ↦ hsub hu hA)]
    with p hp hA
  exact hp.2 ⟨p.1, hp.1, hA⟩

/-- The same with the locally compact factor on the right. -/
theorem coherent_prod_right [CompactlyCoherentSpace X] [LocallyCompactSpace Y] :
    CompactlyCoherentSpace (X × Y) := by
  have : CompactlyCoherentSpace (Y × X) := coherent_prod
  refine .of_isClosed fun A h ↦ ?_
  have hs : IsClosed ((Homeomorph.prodComm Y X) ⁻¹' A) := by
    refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hK ↦ ?_
    have := isCompact_iff_compactSpace.mp hK
    exact isClosed_preimage_of_traces h (f := fun u : K ↦ Homeomorph.prodComm Y X u.val)
      ((Homeomorph.continuous _).comp continuous_subtypeVal)
  exact (Homeomorph.isClosed_preimage _).mp hs

end TopologyByExample.CompactTests
