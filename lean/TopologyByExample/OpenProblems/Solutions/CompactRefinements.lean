/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.FullNormality
import Mathlib.Topology.Compactness.LocallyFinite

/-!
# Compact neighbourhoods with compact closure

In a weakly locally compact space, cover by the interiors of compact sets.
A locally finite refinement forces every compact set to have compact closure.
Two successive point-star refinements give a neighbourhood with compact closure
at every point. Both arguments work without separation axioms.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CompactRefinements

open FrontierMined

variable {X : Type} [TopologicalSpace X] [WeaklyLocallyCompactSpace X]

private theorem para [ParacompactSpace X] : LocallyRelativelyCompactSpace X := by
  choose K hk hn using fun x : X ↦ exists_compact_mem_nhds x
  have hcov : ⋃ x, interior (K x) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x,mem_interior_iff_mem_nhds.mpr (hn x)⟩
  obtain ⟨ι,V,ho,hv,hf,hr⟩ := ParacompactSpace.locallyFinite_refinement X
    (fun x ↦ interior (K x)) (fun _ ↦ isOpen_interior) hcov
  choose a ha using hr
  apply locallyRelativelyCompactSpace_iff_closed.mpr
  intro x
  refine ⟨closure (K x),Filter.mem_of_superset (hn x) subset_closure,isClosed_closure,?_⟩
  have hfin := hf.finite_nonempty_inter_compact (hk x)
  have hc := hfin.isCompact_biUnion (f := K ∘ a) fun i _ ↦ hk (a i)
  apply hc.of_isClosed_subset isClosed_closure
  intro y hy
  obtain ⟨i,hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, V i by rw [hv]; trivial)
  exact mem_iUnion₂.mpr ⟨i,mem_closure_iff.mp hy (V i) (ho i) hi,interior_subset (ha i hi)⟩

private theorem stars [FullyT4Space X] : LocallyRelativelyCompactSpace X := by
  choose K hk hn using fun x : X ↦ exists_compact_mem_nhds x
  let U (x : X) := interior (K x)
  have hcov : ⋃₀ range U = univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨U x,mem_range_self x,mem_interior_iff_mem_nhds.mpr (hn x)⟩
  obtain ⟨V,hv,hvc,hvs⟩ := FullyT4Space.pointStar_refinement (range U)
    (by rintro _ ⟨x,rfl⟩; exact isOpen_interior) hcov
  obtain ⟨W,hw,hwc,hws⟩ := FullyT4Space.pointStar_refinement V hv hvc
  have hw' (y : X) := mem_sUnion.mp (show y ∈ ⋃₀ W by rw [hwc]; trivial)
  constructor
  intro x
  obtain ⟨A,ha,hx⟩ := hw' x
  obtain ⟨_,⟨p,rfl⟩,hp⟩ := hvs x
  refine ⟨A,hw A ha,hx,(hk p).of_isClosed_subset isClosed_closure ?_⟩
  intro y hy
  obtain ⟨B,hb,hyb⟩ := hw' y
  obtain ⟨z,hzb,hza⟩ := mem_closure_iff.mp hy B (hw B hb) hyb
  obtain ⟨C,hc,hz⟩ := hws z
  exact interior_subset (hp C hc (hz A ha hza hx) (hz B hb hzb hyb))

private theorem hereditary [HereditarilyParacompactSpace X] : LocallyRelativelyCompactSpace X := by
  have : ParacompactSpace X := CompactHausdorff.hereditarilyParacompact_paracompact
  exact para

/-- TBE-OP-8432. Local finiteness controls compact closures. -/
public theorem op8432 : ¬ Curated100Frontier8432 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn para

/-- TBE-OP-8682. Local finiteness controls compact closures. -/
public theorem op8682 : ¬ Curated100Frontier8682 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn para

/-- TBE-OP-8950. Two point-star refinements give compact closures. -/
public theorem op8950 : ¬ Curated100Frontier8950 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn stars

/-- TBE-OP-9186. Lindelöfness reduces the cover to a countable one. -/
public theorem op9186 : ¬ Curated100Frontier9186 := by
  rintro ⟨Y, t, h, ⟨s, k⟩, hn⟩
  have : ParacompactSpace Y := paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
  exact hn para

/-- TBE-OP-9472. Two point-star refinements give compact closures. -/
public theorem op9472 : ¬ Curated100Frontier9472 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn stars

/-- TBE-OP-9693. Two point-star refinements give compact closures. -/
public theorem op9693 : ¬ Curated100Frontier9693 := by
  rintro ⟨Y, t, h, ⟨s, k⟩, hn⟩
  exact hn stars

/-- TBE-OP-9779. Two point-star refinements give compact closures. -/
public theorem op9779 : ¬ Curated100Frontier9779 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn stars

/-- TBE-OP-9780. Apply the paracompact result to the whole space. -/
public theorem op9780 : ¬ Curated100Frontier9780 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn hereditary

/-- TBE-OP-9861. Apply the paracompact result to the whole space. -/
public theorem op9861 : ¬ Curated100Frontier9861 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn hereditary

/-- TBE-OP-10055. Local finiteness controls compact closures. -/
public theorem op10055 : ¬ Curated100Frontier10055 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn para

/-- TBE-OP-10328. Apply the paracompact result to the whole space. -/
public theorem op10328 : ¬ Curated100Frontier10328 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn hereditary

/-- TBE-OP-10442. Apply the paracompact result to the whole space. -/
public theorem op10442 : ¬ Curated100Frontier10442 := by
  rintro ⟨Y, t, h, ⟨s, k⟩, hn⟩
  exact hn hereditary

end TopologyByExample.OpenProblems.Solutions.CompactRefinements
