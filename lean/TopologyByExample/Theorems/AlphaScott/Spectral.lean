/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.Records
public import TopologyByExample.Theorems.CoherentLimits
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.GenericPoints

/-!
# A spectral space of ideals of finite observations

Directed suprema are unions. Finitely many generators of common upper
bounds ensure that each ultrafilter has a greatest limit, giving
coherence. The empty observation supplies a focal point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.SpectralModel

variable {X : Type*} {T : OmegaOne → Set X}

/-- The points of the spectral model. -/
abbrev Model (T : OmegaOne → Set X) := Order.Ideal (Record T)

/-- The open neighbourhood requiring one finite observation. -/
def cone (a : Record T) : Set (Model T) := {I | a ∈ I}

variable {I J : Model T} {a b : Record T}

/-- Extending a record shrinks its neighbourhood. -/
theorem cone_anti (h : a ≤ b) : cone b ⊆ cone a := fun I hi ↦ I.lower h hi

instance : TopologicalSpace (Model T) where
  IsOpen U := ∀ I ∈ U, ∃ a ∈ I, cone a ⊆ U
  isOpen_univ I _ := by
    obtain ⟨a, ha⟩ := I.nonempty
    exact ⟨a, ha, subset_univ _⟩
  isOpen_inter U W hU hW I h := by
    obtain ⟨a, ha, hu⟩ := hU I h.1
    obtain ⟨b, hb, hw⟩ := hW I h.2
    obtain ⟨c, hc, hac, hbc⟩ := I.directed a ha b hb
    exact ⟨c, hc, subset_inter ((cone_anti hac).trans hu) ((cone_anti hbc).trans hw)⟩
  isOpen_sUnion F hF I h := by
    obtain ⟨U, hu, hi⟩ := h
    obtain ⟨a, ha, hs⟩ := hF U hu I hi
    exact ⟨a, ha, hs.trans (subset_sUnion_of_mem hu)⟩

/-- Each record gives an open set. -/
theorem isOpen_cone (a : Record T) : IsOpen (cone a) :=
  fun _ ha ↦ ⟨a, ha, Subset.rfl⟩

/-- The neighbourhood basis is indexed by the records of the ideal. -/
theorem basis (I : Model T) : (𝓝 I).HasBasis (fun _ : I ↦ True) (fun a ↦ cone a.val) := by
  refine ⟨fun {U} ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
  · obtain ⟨W, hw, ho, hi⟩ := mem_nhds_iff.mp hu
    obtain ⟨a, ha, hs⟩ := ho I hi
    exact ⟨⟨a, ha⟩, trivial, hs.trans hw⟩
  rintro ⟨a, -, hs⟩
  exact mem_of_superset ((isOpen_cone _).mem_nhds a.property) hs

/-- Specialisation is inclusion of ideals. -/
theorem spec_iff : SpecLE I J ↔ I ≤ J := by
  refine ⟨fun h a ha ↦ specLE_iff_forall_isOpen.mp h _ (isOpen_cone a) ha,
    fun h ↦ specLE_iff_forall_isOpen.mpr fun U hu hi ↦ ?_⟩
  obtain ⟨a, ha, hs⟩ := hu I hi
  exact hs (h ha)

/-- A cone is the upper set of the corresponding principal ideal. -/
theorem saturation_principal (a : Record T) :
    saturation {Order.Ideal.principal a} = cone a := by
  rw [saturation_singleton_eq]
  exact Set.ext fun _ ↦ spec_iff.trans Order.Ideal.principal_le_iff

instance : T0Space (Model T) where
  t0 {_ _} h := le_antisymm (spec_iff.mp (specLE_iff_specializes.mpr h.symm.specializes))
    (spec_iff.mp (specLE_iff_specializes.mpr h.specializes))

instance : BSpace (Model T) where
  exists_open_saturation U ho I hi := by
    obtain ⟨a, ha, hs⟩ := ho I hi
    refine ⟨Order.Ideal.principal a, hs (Order.Ideal.mem_principal.mpr (le_refl a)), ?_, ?_⟩
    · rw [saturation_principal]
      exact isOpen_cone a
    rw [saturation_principal]
    exact ha

instance : DSpace (Model T) where
  t0 := inferInstance
  exists_lub_and_mem_closure D hne hd := by
    let U := ⋃ I ∈ D, (I : Set (Record T))
    have hu : Order.IsIdeal U := by
      constructor
      · intro a b hab hb
        obtain ⟨I, hi, h⟩ := mem_iUnion₂.mp hb
        exact mem_iUnion₂.mpr ⟨I, hi, I.lower hab h⟩
      · obtain ⟨I, hi⟩ := hne
        obtain ⟨a, ha⟩ := I.nonempty
        exact ⟨a, mem_iUnion₂.mpr ⟨I, hi, ha⟩⟩
      intro a ha b hb
      obtain ⟨I, hi, hi'⟩ := mem_iUnion₂.mp ha
      obtain ⟨J, hj, hj'⟩ := mem_iUnion₂.mp hb
      obtain ⟨K, hk, hik, hjk⟩ := hd I hi J hj
      obtain ⟨c, hc, hac, hbc⟩ := K.directed _ (spec_iff.mp hik hi') _ (spec_iff.mp hjk hj')
      exact ⟨c, mem_iUnion₂.mpr ⟨K, hk, hc⟩, hac, hbc⟩
    let P := hu.toIdeal
    refine ⟨P, ⟨fun I hi ↦ spec_iff.mpr ?_, fun J hj ↦ spec_iff.mpr ?_⟩, ?_⟩
    · exact fun _ ha ↦ mem_iUnion₂.mpr ⟨I, hi, ha⟩
    · exact iUnion₂_subset fun I hi ↦ spec_iff.mp (hj I hi)
    refine mem_closure_iff.mpr fun W ho hp ↦ ?_
    obtain ⟨a, ha, hs⟩ := ho P hp
    obtain ⟨I, hi, hi'⟩ := mem_iUnion₂.mp (show a ∈ U from ha)
    exact ⟨I, hs hi', hi⟩

instance : ScottTopologySpace (Model T) := by
  have : CSpace (Model T) := cSpace_of_bSpace
  exact scottTopologySpace_of_cSpace_of_dSpace

instance : SoberSpace (Model T) := by
  have : CSpace (Model T) := cSpace_of_bSpace
  exact soberSpace_of_cSpace_of_dSpace

instance : WellFilteredSpace (Model T) := wellFilteredSpace_of_soberSpace

variable [Nonempty X]

/-- Every point includes the empty observation. -/
theorem cone_bot (T : OmegaOne → Set X) : cone (⊥ : Record T) = univ := by
  refine eq_univ_of_forall fun I ↦ ?_
  obtain ⟨a, ha⟩ := I.nonempty
  exact I.lower bot_le ha

instance : HasFocalPoint (Model T) where
  out := ⟨⊥, fun _ ↦ specLE_iff_specializes.mp (spec_iff.mpr bot_le)⟩

instance : CompactSpace (Model T) where
  isCompact_univ := by
    rw [← cone_bot T, ← saturation_principal]
    exact isCompact_saturation_singleton _

/-- The records whose cones belong to an ultrafilter form its greatest limit. -/
theorem greatest_limit (f : Ultrafilter (Model T)) :
    ∃ I : Model T, f.toFilter ≤ 𝓝 I ∧ ∀ J, f.toFilter ≤ 𝓝 J → SpecLE J I := by
  let D := {a : Record T | cone a ∈ f}
  have hd : Order.IsIdeal D := by
    constructor
    · exact fun _ _ hab hb ↦ f.mem_of_superset hb (cone_anti hab)
    · refine ⟨⊥, ?_⟩
      change cone (⊥ : Record T) ∈ f
      rw [cone_bot]
      exact univ_mem
    intro a ha b hb
    obtain ⟨F, hf, hs, ht⟩ := Record.common a b
    have h : (⋃ c ∈ F, cone c) ∈ f := by
      refine f.mem_of_superset (inter_mem (show cone a ∈ f from ha) (show cone b ∈ f from hb)) ?_
      rintro I ⟨hi, hj⟩
      obtain ⟨d, hd, had, hbd⟩ := I.directed _ hi _ hj
      obtain ⟨c, hc, hcd⟩ := ht d had hbd
      exact mem_iUnion₂.mpr ⟨c, hc, I.lower hcd hd⟩
    obtain ⟨c, hc, hm⟩ := (Ultrafilter.finite_biUnion_mem_iff hf).mp h
    exact ⟨c, hm, hs c hc⟩
  refine ⟨hd.toIdeal, ?_, fun J hj ↦ spec_iff.mpr fun a ha ↦ ?_⟩
  · exact (basis hd.toIdeal).ge_iff.mpr fun a _ ↦ a.property
  exact hj ((isOpen_cone a).mem_nhds ha)

/-- Limit sets of ultrafilters are directed. -/
theorem directed_limits (T : OmegaOne → Set X) : DirectedUltrafilterLimits (Model T) := by
  intro f I J hi hj
  obtain ⟨K, hk, hs⟩ := greatest_limit f
  exact ⟨K, hk, hs I hi, hs J hj⟩

instance : CoherentSpace (Model T) := (directed_limits T).coherentSpace

instance : SpectralSpace (Model T) := by
  have : PrespectralSpace (Model T) := prespectralSpace_of_bSpace
  exact Spectral.of_coherent

end TopologyByExample.Alpha.SpectralModel
