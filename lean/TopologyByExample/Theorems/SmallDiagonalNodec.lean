/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalSigmaDiscrete
public import TopologyByExample.Theorems.SmallDiagonalCountability
public import TopologyByExample.Theorems.DenseSets
import all TopologyByExample.Theorems.NodecSequences

/-!
# Countably compact nodec spaces with a small diagonal

The closed nonisolated points have no infinite discrete subspace.
Only countably many points can fail to be closed, so there are
countably many nonisolated points in all. This gives compactness
and leaves too few condensation points for an uncountable space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X]

section CountablyCompact

variable [CountablyCompactSpace X]

private theorem finite_closed_discrete {S : Set X} (hc : IsClosed S) (hd : IsDiscrete S) :
    S.Finite := by
  by_contra hi
  obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ _) hi
  exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hc, hd⟩ x hx

/-- At most countably many points are nonisolated. -/
theorem countable_nonisolated_of_nodec (h : SmallDiagonal X) (hn : NodecSpace X) :
    {x : X | ¬ IsOpen ({x} : Set X)}.Countable := by
  let S := {x : X | IsClosed ({x} : Set X) ∧ ¬ IsOpen ({x} : Set X)}
  have : NoInfiniteDiscreteSubspace S := by
    constructor
    intro D hd
    have hD := hd.image IsEmbedding.subtypeVal.isInducing
    apply (finite_image_iff Subtype.val_injective.injOn).mp
    apply finite_closed_discrete _ hD
    refine hn.closed_discrete_of_closed_points hD ?_ ?_
    · rintro _ ⟨x, -, rfl⟩
      exact x.property.1
    rintro _ ⟨x, -, rfl⟩
    exact x.property.2
  have hs : SmallDiagonal S := h.of_injective continuous_subtypeVal Subtype.val_injective
  have hc := countable_coe_iff.mp hs.countable_of_noInfiniteDiscrete
  obtain ⟨A, ha, hA⟩ := h.countable_support
  refine (ha.union hc).mono fun x hx ↦ or_iff_not_imp_left.mpr fun hxa ↦ ⟨?_, hx⟩
  apply isClosed_of_closure_subset
  intro y hy
  exact Eq.symm (by_contra fun hne ↦ hxa (hA x y hne (specializes_iff_mem_closure.mpr hy)).1)

private theorem compact_of_countable_nonisolated
    (h : {x : X | ¬ IsOpen ({x} : Set X)}.Countable) : CompactSpace X := by
  apply isCompact_univ_iff.mp
  apply IsLindelof.isCompact CountablyCompactSpace.isCountablyCompact_univ
  let S := {x : X | ¬ IsOpen ({x} : Set X)}
  have hd : IsDiscrete (univ \ S) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    exact ⟨{x}, not_not.mp hx.2, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  refine (isLindelof_iff_of_discrete_remainder (subset_univ _) h.isLindelof hd).mpr ?_
  exact fun _ ho hs ↦ (finite_closed_discrete (isClosed_univ.sdiff ho)
    (hd.mono (sdiff_subset_sdiff_right hs))).countable

/-- Countably compact nodec spaces with a small diagonal are countable. -/
theorem countable_of_nodec (h : SmallDiagonal X) (hn : NodecSpace X) : Countable X := by
  have hc := h.countable_nonisolated_of_nodec hn
  have := compact_of_countable_nonisolated hc
  rw [← countable_univ_iff]
  by_contra hu
  refine h.uncountable_condensation hu (hc.mono ?_)
  intro x hx ho
  exact hx {x} ho (mem_singleton _) ((countable_singleton _).mono inter_subset_left)

end CountablyCompact

/-- Apply the countability test inside each compact subspace. -/
theorem compactSetsCountable_of_nodec (h : SmallDiagonal X) (hn : NodecSpace X) :
    CompactSetsCountable X := by
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  have hd : SmallDiagonal K := h.of_injective continuous_subtypeVal Subtype.val_injective
  exact countable_coe_iff.mp (hd.countable_of_nodec (hn.of_isEmbedding IsEmbedding.subtypeVal))

end TopologyByExample.SmallDiagonal
