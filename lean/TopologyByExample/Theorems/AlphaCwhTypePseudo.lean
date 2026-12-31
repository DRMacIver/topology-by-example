/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCwhTypeCovers
public import TopologyByExample.Theorems.AlphaTypeOneTests
import all TopologyByExample.Theorems.AlphaTypeOneTests

/-!
# Pseudonormality via closed specialisations

A locally finite open refinement permits shrinking simultaneously on
a countable closed set. At closed specialisations we use either a
countable base at the point itself or a compact witness of countable
outer character whose closure is compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X] [CountablyParacompactSpace X]

/-- A countably paracompact space is pseudonormal if each point of a
closed set has a neighbourhood whose closure misses the other closed set. -/
private theorem pseudo_of_shrinks
    (h : ∀ {x : X} {t : Set X}, IsClosed t → Disjoint (closure {x}) t →
      ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Disjoint (closure U) t) :
    PseudonormalSpace X := by
  constructor
  intro s t hc hs ht hd
  have : Countable s := hc.to_subtype
  choose U ho hx hu using fun x : s ↦ h ht
    (hd.mono_left (closure_minimal (singleton_subset_iff.mpr x.property) hs))
  have hcov : ⋃₀ insert sᶜ (range U) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hxs : x ∈ s
    · exact ⟨_, mem_insert_of_mem _ (mem_range_self (f := U) ⟨x, hxs⟩), hx _⟩
    exact ⟨_, mem_insert _ _, hxs⟩
  obtain ⟨V, hv, hvc, hf, href⟩ := CountablyParacompactSpace.locallyFinite_refinement _
    ((countable_range U).insert sᶜ) (by
      rintro _ (rfl | ⟨x, rfl⟩)
      · exact hs.isOpen_compl
      · exact ho x) hcov
  let I := {v : V | (v.val ∩ s).Nonempty}
  let W (i : I) := i.val.val
  have hfin : LocallyFinite W := hf.comp_injective Subtype.val_injective
  have hsW : s ⊆ ⋃ i, W i := by
    intro x hxs
    obtain ⟨v, hv', hxv⟩ := mem_sUnion.mp (hvc.ge (mem_univ x))
    exact mem_iUnion.mpr ⟨⟨⟨v, hv'⟩, x, hxv, hxs⟩, hxv⟩
  refine ⟨⋃ i, W i, (closure (⋃ i, W i))ᶜ, isOpen_iUnion (fun i ↦ hv _ i.val.property),
    isClosed_closure.isOpen_compl, hsW, ?_, disjoint_compl_right.mono_left subset_closure⟩
  rw [hfin.closure_iUnion, compl_iUnion, subset_iInter_iff]
  intro i
  obtain ⟨u, hmem, hsub⟩ := href _ i.val.property
  rcases hmem with rfl | ⟨x, rfl⟩
  · obtain ⟨y, hy, hys⟩ := i.property
    exact (hsub hy hys).elim
  exact ((hu x).mono_left (closure_mono hsub)).subset_compl_left

variable [CollectionwiseHausdorffSpace X]

/-- Countable character of every closed point suffices. -/
theorem pseudo_of_first [FirstCountableTopology X]
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X)) :
    PseudonormalSpace X := by
  apply pseudo_of_shrinks
  intro x F hf hd
  obtain ⟨p, hp, hc⟩ := pts x
  have hb : (𝓝ˢ ({p} : Set X)).IsCountablyGenerated := by
    rw [nhdsSet_singleton]
    infer_instance
  obtain ⟨U, V, hu, hv, hpu, hfv, huv⟩ := separate_of_outer_character pts isCompact_singleton
    hb hf (hd.mono_left (closure_minimal (singleton_subset_iff.mpr hp) isClosed_closure))
  exact ⟨U, hu, (specializes_iff_mem_closure.mpr hp).mem_open hu (hpu rfl),
    (huv.closure_left hv).mono_right hfv⟩

/-- Use the countable outer base and compact closure of the witness. -/
theorem pseudo_of_type (h : PointwiseCountableType X) (c : ClosureCriteria X) :
    PseudonormalSpace X :=
  pseudo_of_shrinks (fun hf ↦ shrink_of_type c.pts h (fun _ ↦ c.compactClosure_of_compact) hf)

/-- Closed countably compact sets are compact in D-spaces. -/
theorem pseudo_type_dSpace (h : PointwiseCountableType X) (hd : VanDouwenDSpace X) :
    PseudonormalSpace X :=
  pseudo_of_type h (.dSpace hd)

section T0

variable [T0Space X]

/-- Submetacompactness supplies both closed point criteria. -/
theorem pseudo_type_submeta [SubmetacompactSpace X] (h : PointwiseCountableType X) :
    PseudonormalSpace X :=
  pseudo_of_type h .submeta

/-- Use a point-countable refinement together with countable metacompactness. -/
theorem pseudo_type_meta [MetaLindelofSpace X] (h : PointwiseCountableType X) :
    PseudonormalSpace X :=
  pseudo_of_type h .metaLindelof

/-- Countable compactness of singleton closures gives closed points. -/
theorem pseudo_type_closed (h : PointwiseCountableType X)
    (hc : ∀ {F : Set X}, IsClosed F → IsCountablyCompact F → IsCompact F) :
    PseudonormalSpace X :=
  pseudo_of_type h ⟨fun x ↦ closedPoint_of_compact_closure_singleton x
    (hc isClosed_closure (isCountablyCompact_closure_singleton_of_countablyMetacompact x)), hc⟩

/-- Use compactness on countably compact σ-discrete spaces. -/
theorem pseudo_type_sigma [SigmaDiscreteSpace X] (h : PointwiseCountableType X) :
    PseudonormalSpace X :=
  pseudo_type_closed h fun _ ↦ Alpha.compact_sigma

/-- Use compactness on countably compact Δ-spaces. -/
theorem pseudo_type_delta (h : PointwiseCountableType X) (hd : DeltaSetSpace X) :
    PseudonormalSpace X :=
  pseudo_type_closed h fun _ ↦ Alpha.compact_delta hd

end T0

variable [FirstCountableTopology X]

/-- In a T₁⁄₂ space every point specialises to a closed point. -/
theorem pseudo_first_tHalf (ht : THalfSpace X) : PseudonormalSpace X :=
  pseudo_of_first ht.closedPoint

/-- The fixed-point property supplies closed specialisations. -/
theorem pseudo_first_fixed [FixedPointProperty X] : PseudonormalSpace X :=
  pseudo_of_first closed_fixed_points

/-- Use finite orbit height to find closed specialisations. -/
theorem pseudo_first_orbits [T0Space X] [TorsionHomeomorphismGroup X]
    [FinitelyManyOrbitsSpace X] : PseudonormalSpace X :=
  pseudo_of_first closed_orbit_points

end TopologyByExample.CollectionwiseHausdorffSpace
