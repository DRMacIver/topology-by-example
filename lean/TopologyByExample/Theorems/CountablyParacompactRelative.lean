/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCompactNetwork
public import TopologyByExample.Theorems.CountableKernels
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.DowkerTransfers

/-!
# Relatively compact sets in countably paracompact spaces

A set way below the whole space meets only finitely many members of a locally
finite refinement. When the refinement is open, those members also cover the
closure. Countable paracompactness thus gives countably compact closures. Under
any of three further covering conditions these closures are compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a van Douwen D-space every closed countably compact subspace is compact. -/
theorem VanDouwenDSpace.compact_of_countablyCompact (h : VanDouwenDSpace X)
    {s : Set X} (hc : IsClosed s) (hs : IsCountablyCompact s) : IsCompact s := by
  have : CountablyCompactSpace s := isCountablyCompact_iff_countablyCompactSpace.mp hs
  have hd := h.of_closedEmbedding hc.isClosedEmbedding_subtypeVal
  exact isCompact_iff_compactSpace.mpr
    (hd.compact_of_limitPointCompact limitPointCompact_of_countablyCompactSpace)

variable [CountablyParacompactSpace X]

/-- A set way below a countably paracompact space has countably compact closure. -/
theorem WayBelowOpen.isCountablyCompact_closure {A : Set X} (h : WayBelowOpen A univ) :
    IsCountablyCompact (closure A) := by
  classical
  refine isCountablyCompact_iff_countable_open_cover.mpr fun U ho hc ↦ ?_
  obtain ⟨V, hv, hcov, hlf, hsub⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (insert (closure A)ᶜ (range U)) ((countable_range U).insert _)
    (forall_mem_insert.mpr ⟨isClosed_closure.isOpen_compl, forall_mem_range.mpr ho⟩) (by
      rw [sUnion_insert, sUnion_range]
      exact eq_univ_of_forall fun x ↦ or_iff_not_imp_left.mpr fun hx ↦ hc (not_not.mp hx))
  let M := {v : V | (v.val ∩ A).Nonempty}
  have : Fintype M := (h.finite_meeting hlf).fintype
  have refines (v : M) : ∃ i, v.val.val ⊆ U i := by
    obtain ⟨_, (rfl | ⟨i, rfl⟩), hs⟩ := hsub _ v.val.property
    · obtain ⟨x, hx, ha⟩ := v.property
      exact (hs hx (subset_closure ha)).elim
    exact ⟨i, hs⟩
  choose f hf using refines
  refine ⟨Finset.univ.image f, fun x hx ↦ ?_⟩
  obtain ⟨v, hv', hxv⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃₀ V)
  let w : M := ⟨⟨v, hv'⟩, mem_closure_iff.mp hx v (hv v hv') hxv⟩
  exact mem_iUnion₂.mpr ⟨f w, Finset.mem_image_of_mem f (Finset.mem_univ w), hf w hxv⟩

namespace CountablyParacompactSpace

private theorem of_core [CoreCompactSpace X]
    (h : ∀ {s : Set X}, IsClosed s → IsCountablyCompact s → IsCompact s) :
    LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  obtain ⟨U, hu, hx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
  exact ⟨U, hu, hx, h isClosed_closure hw.isCountablyCompact_closure⟩

private theorem of_weak [WeaklyLocallyCompactSpace X]
    (h : ∀ {s : Set X}, IsClosed s → IsCountablyCompact s → IsCompact s) :
    LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  have hw : WayBelowOpen (interior K) univ := by
    refine ⟨subset_univ _, fun U ho hc ↦ ?_⟩
    obtain ⟨F, hf, hfin, hcov⟩ := hk.elim_finite_subcover_image ho
      (by simpa only [sUnion_eq_biUnion] using (subset_univ K).trans hc)
    exact ⟨F, hf, hfin, interior_subset.trans (by simpa only [sUnion_eq_biUnion] using hcov)⟩
  exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hx,
    h isClosed_closure hw.isCountablyCompact_closure⟩

/-- In the core-compact case, submetacompactness gives compact closures. -/
theorem locallyRelativelyCompact_of_core_submeta [CoreCompactSpace X] [SubmetacompactSpace X] :
    LocallyRelativelyCompactSpace X :=
  of_core compact_of_submeta

/-- In the core-compact case, meta-Lindelöfness gives compact closures. -/
theorem locallyRelativelyCompact_of_core_meta [CoreCompactSpace X] [MetaLindelofSpace X] :
    LocallyRelativelyCompactSpace X :=
  of_core compact_of_meta

/-- The van Douwen D-space property gives compact closures in the core-compact case. -/
theorem locallyRelativelyCompact_of_core_dSpace [CoreCompactSpace X] (h : VanDouwenDSpace X) :
    LocallyRelativelyCompactSpace X :=
  of_core h.compact_of_countablyCompact

/-- Submetacompactness gives compact closures in the weakly locally compact case. -/
theorem locallyRelativelyCompact_of_weak_submeta [WeaklyLocallyCompactSpace X]
    [SubmetacompactSpace X] : LocallyRelativelyCompactSpace X :=
  of_weak compact_of_submeta

/-- Meta-Lindelöfness gives compact closures in the weakly locally compact case. -/
theorem locallyRelativelyCompact_of_weak_meta [WeaklyLocallyCompactSpace X]
    [MetaLindelofSpace X] : LocallyRelativelyCompactSpace X :=
  of_weak compact_of_meta

/-- The van Douwen D-space property gives compact closures in the weakly locally compact case. -/
theorem locallyRelativelyCompact_of_weak_dSpace [WeaklyLocallyCompactSpace X]
    (h : VanDouwenDSpace X) : LocallyRelativelyCompactSpace X :=
  of_weak h.compact_of_countablyCompact

end CountablyParacompactSpace

end TopologyByExample
