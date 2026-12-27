/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteOpenMaps
public import TopologyByExample.Theorems.FibreMaximum
public import TopologyByExample.Theorems.WildPoints
import TopologyByExample.Theorems.DendriteContraction

/-!
# Circles lift as subsets under finite open maps

A compact metrisable space admitting an open finite-to-one map
onto the circle must contain an embedded circle. Indeed, each
component maps onto the circle and a continuous argument on one
component would descend by maximising on fibres. The local version
pulls small circles back even at branch points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An open surjection with compact source onto the circle is never
nullhomotopic. A continuous argument would descend from the source. -/
theorem not_nullhomotopic_of_open_surjective_circle [CompactSpace X]
    {f : C(X, Circle)} (ho : IsOpenMap f) (hs : Surjective f) : ¬f.Nullhomotopic := by
  intro hn
  obtain ⟨u, hu⟩ := mem_argumentSubgroup_iff_nullhomotopic.mpr hn
  exact id_notMem_argumentSubgroup (exists_lift_of_comp_open_closed (p := Circle.exp)
    (g := ContinuousMap.id Circle) ho f.continuous.isClosedMap hs
    (fun y ↦ (isClosed_singleton.preimage f.continuous).isCompact) u.continuous hu)

variable [MetrizableSpace X]

/-- A continuous open closed surjection with finite fibres from a
metrisable space to the circle forces a circle in the source. -/
theorem not_noSimpleClosedCurve_of_open_closed_circle {f : X → Circle} (hf : Continuous f)
    (ho : IsOpenMap f) (hc : IsClosedMap f) (hs : Surjective f)
    (hfin : ∀ y, (f ⁻¹' {y}).Finite) : ¬ NoSimpleClosedCurve X := by
  intro hn
  have : LocallyConnectedSpace Circle :=
    (Circle.isCoveringMap_exp.isQuotientMap Circle.exp_surjective).locallyConnectedSpace
  have := compactSpace_of_finite_fibres hf hc hfin
  have := locallyConnectedSpace_of_open_closed_finite_fibres hf ho hc hfin
  obtain ⟨x, _⟩ := hs 1
  let K := connectedComponent x
  have hk : IsClopen K := isClopen_connectedComponent
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isClosed.isCompact
  have : ConnectedSpace K := isConnected_iff_connectedSpace.mp isConnected_connectedComponent
  have := hk.isOpen.locallyConnectedSpace
  let := metrizableSpaceMetric K
  have : LocallyPathConnectedSpace K :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have : ContractibleSpace K := NoSimpleClosedCurve.contractibleSpace fun e he ↦
    hn ((ContinuousMap.subtypeVal K).comp e) (Subtype.val_injective.comp he)
  let g : C(K, Circle) := ⟨K.domRestrict f, hf.comp continuous_subtypeVal⟩
  have hg : Surjective g := by
    have hcl : IsClopen (f '' K) := ⟨hc _ hk.isClosed, ho _ hk.isOpen⟩
    intro z
    have hz : z ∈ f '' K := by
      rw [hcl.eq_univ ((show K.Nonempty from ⟨x, mem_connectedComponent⟩).image _)]
      exact mem_univ _
    obtain ⟨a, ha, rfl⟩ := hz
    exact ⟨⟨a, ha⟩, rfl⟩
  exact not_nullhomotopic_of_open_surjective_circle (f := g)
    (ho.domRestrict hk.isOpen) hg ((id_nullhomotopic K).comp_right g)

/-- Lifting sets homeomorphic to a circle without specifying a
parametrisation of the lift. -/
theorem not_noSimpleClosedCurve_of_open_closed_onto_circle {f : X → Y} (hf : Continuous f)
    (ho : IsOpenMap f) (hc : IsClosedMap f) (hs : Surjective f)
    (hfin : ∀ y, (f ⁻¹' {y}).Finite) (e : Circle ≃ₜ Y) : ¬ NoSimpleClosedCurve X := by
  refine not_noSimpleClosedCurve_of_open_closed_circle (e.symm.continuous.comp hf)
    (e.symm.isOpenMap.comp ho) (e.symm.isClosedMap.comp hc) (e.symm.surjective.comp hs) ?_
  intro z
  exact (hfin (e z)).subset fun x hx ↦ e.symm_apply_eq.mp hx

variable [T2Space Y] {f : X → Y}

/-- Small circles pull back along continuous open closed maps with
finite fibres, with no assumption of local injectivity. -/
theorem mem_circleAccumulation_of_open_closed (hf : Continuous f) (ho : IsOpenMap f)
    (hc : IsClosedMap f) (hfin : ∀ y, (f ⁻¹' {y}).Finite)
    {x : X} (hx : f x ∈ circleAccumulation Y) : x ∈ circleAccumulation X := by
  intro U hu hn
  obtain ⟨V, hv, h⟩ := exists_open_closed_patch hf ho hc (hfin (f x)) hu
  obtain ⟨e, he⟩ := not_forall.mp (hx V hv)
  let i := (ContinuousMap.subtypeVal V).comp e
  have hi : Injective i := Subtype.val_injective.comp (not_not.mp he)
  obtain ⟨A, ha, hs, _, _, ho', hc', hs'⟩ :=
    h (range i) (range_subset_iff.mpr fun z ↦ (e z).property)
  exact not_noSimpleClosedCurve_of_open_closed_onto_circle (hf.subtype_map ha)
    ho' hc' hs' (finite_fibres_subtype_map ha hfin)
    (i.continuous.isClosedEmbedding hi).isEmbedding.toHomeomorph fun g hg ↦
      hn ((ContinuousMap.inclusion hs).comp g) ((inclusion_injective hs).comp hg)

end TopologyByExample
