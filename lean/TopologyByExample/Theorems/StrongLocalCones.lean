/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Principal upper sets under strong local homogeneity

If a point has a strict generalisation, a homeomorphism supported in a small
neighbourhood can move the generalisation to the point. Its image of the point
is then a strict specialisation in that neighbourhood. A smaller basic open set
can omit the new point, so all the supported homeomorphisms there fix it.
This puts the whole smaller open set inside a principal upper set.

In the homogeneous case, failure of R₀ thus gives a basis of compact contractible
neighbourhoods at every point. In contrast, no such strict specialisation can
occur in a strongly locally homogeneous space with a compact open basis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.StrongLocalCones

variable {X : Type*} [TopologicalSpace X]

private theorem move_above (e : X ≃ₜ X) {x z : X} (h : SpecLE x z)
    (hn : ¬SpecLE z x) : SpecLE (e x) (e z) ∧ ¬SpecLE (e z) (e x) :=
  ⟨h.map e.continuous, fun h' ↦ hn ((Homeomorph.specLE_iff e).mp h')⟩

private theorem minimal {K : Set X} (hk : IsCompact K) (hne : K.Nonempty) :
    ∃ m ∈ K, ∀ t ∈ K, SpecLE t m → SpecLE m t := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : Nonempty K := hne.to_subtype
  obtain ⟨F, _, ⟨m, hm⟩, hf, hmin⟩ :=
    (isClosed_univ (X := K)).exists_minimal_nonempty_closed_subset univ_nonempty
  refine ⟨m.val, m.property, fun t ht htm ↦ ?_⟩
  let y : K := ⟨t, ht⟩
  have hy : y ∈ F :=
    ((subtype_specializes_iff m y).mpr (specLE_iff_specializes.mp htm)).mem_closed hf hm
  have he := hmin (closure ({y} : Set K))
    (closure_minimal (singleton_subset_iff.mpr hy) hf)
    ⟨y, subset_closure (mem_singleton _)⟩ isClosed_closure
  have hmy : SpecLE m y := show m ∈ closure ({y} : Set K) from he.symm ▸ hm
  exact hmy.map continuous_subtypeVal

/-- Compact point closures and open orbits force symmetric specialisation. -/
theorem r0_of_compact_closures [OpenOrbitsSpace X]
    (hc : ∀ x : X, IsCompact (closure ({x} : Set X))) : R0Space X := by
  refine ⟨⟨fun x y h ↦ ?_⟩⟩
  obtain ⟨m, hm, hmin⟩ := minimal (hc x) ⟨x, subset_closure (mem_singleton _)⟩
  obtain ⟨e, he⟩ := (specializes_iff_mem_closure.mpr hm).mem_open (OpenOrbitsSpace.out m)
    ⟨Homeomorph.refl _, rfl⟩
  have hy : SpecLE (e.symm y) m := by
    rw [← Homeomorph.specLE_iff e, e.apply_symm_apply, he]
    exact specLE_iff_specializes.mpr h
  have hmy := (hmin _ (hy.trans hm) hy).map e.continuous
  rw [e.apply_symm_apply, he] at hmy
  exact specLE_iff_specializes.mp hmy

/-- Locally relatively compact spaces with open homeomorphism orbits are R₀. -/
theorem r0_of_locallyRelativelyCompact [OpenOrbitsSpace X] [LocallyRelativelyCompactSpace X] :
    R0Space X := by
  apply r0_of_compact_closures
  intro x
  obtain ⟨U, _, hx, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
  exact hc.of_isClosed_subset isClosed_closure (closure_mono (singleton_subset_iff.mpr hx))

section Strong

variable [StronglyLocallyHomogeneousSpace X]

private theorem descend {x z : X} (h : SpecLE x z) {U : Set X} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ e : X ≃ₜ X, e z = x ∧ e x ∈ U := by
  obtain ⟨V, hv, hxv, hvu, ht⟩ := StronglyLocallyHomogeneousSpace.out x U hu hx
  have hzv := specLE_iff_forall_isOpen.mp h V hv hxv
  obtain ⟨e, he, hfix⟩ := ht z hzv x hxv
  refine ⟨e, he, hvu ?_⟩
  by_contra hn
  exact hn (by rw [e.injective (hfix _ hn)]; exact hxv)

/-- Near a point with a strict generalisation, every open neighbourhood contains
a strict specialisation whose principal upper set is a neighbourhood of the point. -/
theorem upper_neighbourhood {x z : X} (h : SpecLE x z) (hn : ¬SpecLE z x)
    {U : Set X} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ y ∈ U, SpecLE y x ∧ ¬SpecLE x y ∧ x ∈ interior (saturation ({y} : Set X)) := by
  obtain ⟨e, he, hy⟩ := descend h hu hx
  have hm := move_above e h hn
  rw [he] at hm
  refine ⟨e x, hy, hm.1, hm.2, ?_⟩
  obtain ⟨V, hv, hxv, hsub, ht⟩ := StronglyLocallyHomogeneousSpace.out x _
    isClosed_closure.isOpen_compl (show x ∉ closure ({e x} : Set X) from hm.2)
  have hmiss : e x ∉ V := fun hyv ↦ hsub hyv (subset_closure (mem_singleton _))
  rw [saturation_singleton_eq]
  refine mem_interior_iff_mem_nhds.mpr (mem_of_superset (hv.mem_nhds hxv) fun t ht' ↦ ?_)
  obtain ⟨g, hg, hfix⟩ := ht x hxv t ht'
  have ht'' := hm.1.map g.continuous
  rwa [hfix _ hmiss, hg] at ht''

/-- Strong local homogeneity upgrades the T_D axiom to T₁. -/
theorem t1_of_td [TDSpace X] : T1Space X where
  t1 z := by
    apply isClosed_of_closure_subset
    intro x hx
    obtain ⟨U, F, hu, hf, h⟩ := TDSpace.isLocallyClosed_singleton x
    have hxf : x ∈ U ∩ F := h.symm ▸ mem_singleton x
    obtain ⟨e, he, hy⟩ := descend (show SpecLE x z from hx) hu hxf.1
    have hle := (show SpecLE x z from hx).map e.continuous
    rw [he] at hle
    have hym := closure_minimal (singleton_subset_iff.mpr hxf.2) hf hle
    have hey : e x = x := show e x ∈ ({x} : Set X) from h ▸ ⟨hy, hym⟩
    exact e.injective (hey.trans he.symm)

/-- A strongly locally homogeneous space with a basis of compact opens is R₀. -/
theorem r0_of_compactOpenBasis [PrespectralSpace X] : R0Space X := by
  refine ⟨⟨fun z x h ↦ ?_⟩⟩
  by_contra hn
  obtain ⟨U, hu, hx, _, ht⟩ := StronglyLocallyHomogeneousSpace.out x _ isOpen_univ (mem_univ x)
  obtain ⟨K, ⟨ho, hc⟩, hxk, hku⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hx hu
  obtain ⟨m, hm, hmin⟩ := minimal hc ⟨x, hxk⟩
  obtain ⟨e, he, _⟩ := ht x hx m (hku hm)
  have hstrict := move_above e (specLE_iff_specializes.mpr h)
    (mt specLE_iff_specializes.mp hn)
  rw [he] at hstrict
  obtain ⟨_, hy, hym, hmy, _⟩ := upper_neighbourhood hstrict.1 hstrict.2 ho hm
  exact hmy (hmin _ hy hym)

section Homogeneous

variable [HomogeneousSpace X]

omit [StronglyLocallyHomogeneousSpace X] in
private theorem above (h : ¬R0Space X) (x : X) : ∃ z, SpecLE x z ∧ ¬SpecLE z x := by
  by_contra! hn
  apply h
  refine ⟨⟨fun z a ha ↦ ?_⟩⟩
  obtain ⟨e, he⟩ := HomogeneousSpace.out a x
  have hz := (specLE_iff_specializes.mpr ha).map e.continuous
  rw [he] at hz
  have hm := hn _ hz
  rw [← he] at hm
  exact specLE_iff_specializes.mp ((Homeomorph.specLE_iff e).mp hm)

/-- Without symmetric specialisation the principal upper sets form a neighbourhood
basis of compact contractible sets, with a focal point strictly below the given point. -/
theorem basis (h : ¬R0Space X) (x : X) {V : Set X} (hv : V ∈ 𝓝 x) :
    ∃ y ∈ V, SpecLE y x ∧ ¬SpecLE x y ∧ saturation ({y} : Set X) ∈ 𝓝 x ∧
      saturation ({y} : Set X) ⊆ V ∧ IsCompact (saturation ({y} : Set X)) ∧
      HasFocalPoint (saturation ({y} : Set X)) ∧ ContractibleSpace (saturation ({y} : Set X)) := by
  obtain ⟨z, hz, hn⟩ := above h x
  obtain ⟨U, huv, hu, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨y, hy, hyx, hxy, hi⟩ := upper_neighbourhood hz hn hu hx
  have hf : HasFocalPoint (saturation ({y} : Set X)) := by
    refine ⟨⟨y, mem_saturation_singleton y⟩, fun t ↦ (subtype_specializes_iff _ _).mpr ?_⟩
    exact specLE_iff_specializes.mp (show SpecLE y t.val by
      simpa only [saturation_singleton_eq, mem_ofPred_eq] using t.property)
  refine ⟨y, huv hy, hyx, hxy, mem_interior_iff_mem_nhds.mp hi, ?_,
    isCompact_saturation_singleton y, hf, HasFocalPoint.contractible⟩
  rw [saturation_singleton_eq]
  exact fun _ ht ↦ huv (specLE_iff_forall_isOpen.mp ht _ hu hy)

/-- Every homogeneous strongly locally homogeneous space failing R₀ is a C-space. -/
theorem cSpace (h : ¬R0Space X) : CSpace X where
  exists_mem_interior_saturation U hu x hx := by
    obtain ⟨z, hz, hn⟩ := above h x
    obtain ⟨y, hy, _, _, hi⟩ := upper_neighbourhood hz hn hu hx
    exact ⟨y, hy, hi⟩

/-- The principal upper sets give local compactness. -/
theorem locallyCompact (h : ¬R0Space X) : LocallyCompactSpace X where
  local_compact_nhds x _ hv := by
    obtain ⟨_, _, _, _, hv', hs, hc, _⟩ := basis h x hv
    exact ⟨_, hv', hs, hc⟩

/-- The principal upper sets give weak local contractibility. -/
theorem weakLocalContractible (h : ¬R0Space X) : LocalHomotopy.WeakLocalContractible X := by
  intro x
  obtain ⟨_, _, _, _, hv, _, _, _, hc⟩ := basis h x Filter.univ_mem
  exact ⟨_, hv, hc⟩

end Homogeneous
end Strong

end TopologyByExample.StrongLocalCones
