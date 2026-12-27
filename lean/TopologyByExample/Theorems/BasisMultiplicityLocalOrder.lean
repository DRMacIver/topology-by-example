/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityFinite
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.Topology.Compactness.LocallyFinite
public import Mathlib.Topology.Sober
import Mathlib.Tactic.TypeStar

/-!
# Locally finite bases, compact sets and generic points

Only finitely many basic opens meet a compact set, and the same holds
for its closure. Irreducible sets meet only finitely many basic opens
by local finiteness at any of their points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HasLocallyFiniteBase

variable {X : Type*} [TopologicalSpace X]

/-- Every subset of the closure of a compact set is compact. -/
theorem compact_of_subset_closure (h : HasLocallyFiniteBase X) {K A : Set X}
    (hk : IsCompact K) (ha : A ⊆ closure K) : IsCompact A := by
  classical
  obtain ⟨B, hb, hl⟩ := h
  refine isCompact_of_finite_subcover fun {ι} U ho hc ↦ ?_
  let C := {V : B | (V.val ∩ K).Nonempty ∧ ∃ i : ι, V.val ⊆ U i}
  have hf : C.Finite := (hl.finite_nonempty_inter_compact hk).subset fun _ h ↦ h.1
  have := hf.to_subtype
  choose j hj using fun V : C ↦ V.property.2
  refine ⟨(finite_range j).toFinset, fun y hy ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hy)
  obtain ⟨V, hv, hyV, hs⟩ := hb.exists_subset_of_mem_open hi (ho i)
  let W : C := ⟨⟨V, hv⟩, mem_closure_iff.mp (ha hy) V (hb.isOpen hv) hyV, i, hs⟩
  exact mem_iUnion₂.mpr ⟨j W, (finite_range j).mem_toFinset.mpr (mem_range_self W), hj W hyV⟩

/-- A locally finite basis implies coherence. -/
theorem coherent (h : HasLocallyFiniteBase X) : CoherentSpace X where
  isCompact_inter _ _ hk _ _ _ := h.compact_of_subset_closure hk
    (inter_subset_left.trans subset_closure)

/-- Least neighbourhoods have compact closure under a locally finite basis. -/
theorem locallyRelativelyCompact (h : HasLocallyFiniteBase X) :
    LocallyRelativelyCompactSpace X := by
  have := h.pointFinite.alexandrov
  exact ⟨fun x ↦ ⟨saturation {x}, isOpen_sInter fun _ hu ↦ hu.1, mem_saturation_singleton x,
    h.compact_of_subset_closure (isCompact_saturation_singleton x) Subset.rfl⟩⟩

/-- Every irreducible closed set meets only finitely many basic opens and
has a point belonging to all of them. -/
theorem quasiSober (h : HasLocallyFiniteBase X) : QuasiSober X := by
  classical
  obtain ⟨B, hb, hl⟩ := h
  constructor
  intro F hi hc
  obtain ⟨x, hx⟩ := hi.nonempty
  obtain ⟨W, hw, hf⟩ := BasisMultiplicity.locallyFinite_iff.mpr hl x
  obtain ⟨V, hvw, hv, hxv⟩ := mem_nhds_iff.mp hw
  let C := {U ∈ B | (F ∩ U).Nonempty}
  have hfc : C.Finite := by
    refine hf.subset fun U hu ↦ ⟨hu.1, ?_⟩
    obtain ⟨z, _, hzu, hzv⟩ := hi.2 U V (hb.isOpen hu.1) hv hu.2 ⟨x, hx, hxv⟩
    exact ⟨z, hzu, hvw hzv⟩
  obtain ⟨y, hy, hym⟩ := isIrreducible_iff_sInter.mp hi hfc.toFinset
    (fun U hu ↦ hb.isOpen (hfc.mem_toFinset.mp hu).1)
    (fun U hu ↦ (hfc.mem_toFinset.mp hu).2)
  refine ⟨y, isGenericPoint_def.mpr
    (Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hy) hc) ?_)⟩
  intro z hz
  apply mem_closure_iff.mpr
  intro U ho hzu
  obtain ⟨A, ha, hza, has⟩ := hb.exists_subset_of_mem_open hzu ho
  exact ⟨y, has (mem_sInter.mp hym A (hfc.mem_toFinset.mpr ⟨ha, z, hz, hza⟩)), rfl⟩

/-- In an anticompact, locally relatively compact space each point has a
finite neighbourhood with finite closure. -/
theorem of_anticompact [AnticompactSpace X] [LocallyRelativelyCompactSpace X] :
    HasLocallyFiniteBase X := by
  have h (x : X) : ∃ U ∈ 𝓝 x, (closure U).Finite := by
    obtain ⟨U, ho, hx, hk⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    exact ⟨U, ho.mem_nhds hx, AnticompactSpace.finite_of_isCompact _ hk⟩
  have : LocallyFiniteSpace X := ⟨fun x ↦ by
    obtain ⟨U, hu, hf⟩ := h x
    exact ⟨U, hu, hf.subset subset_closure⟩⟩
  have : AlexandrovDiscrete X := LocallyFiniteSpace.alexandrov
  refine (HasPointFiniteBase.of_finite_closure fun x ↦ ?_).locallyFiniteBase
  obtain ⟨U, hu, hf⟩ := h x
  exact hf.subset (closure_mono (singleton_subset_iff.mpr (mem_of_mem_nhds hu)))

end TopologyByExample.HasLocallyFiniteBase
