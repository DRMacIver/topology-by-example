/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sober
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.GenericPoints

/-!
# Quasi-sober core-compact and locally compact spaces

The Kolmogorov quotient `SeparationQuotient X` of a quasi-sober space is sober, and passing to the
quotient preserves and reflects core-compactness, local compactness and the Baire property. Hence a
quasi-sober core-compact space is locally compact (Hofmann–Lawson for the sober quotient), and a
quasi-sober locally compact space is Baire.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace SeparationQuotient

namespace TopologyByExample.SatB

universe u

variable {X : Type u} [TopologicalSpace X]

/-- An open set of `X` is saturated for the quotient map onto the Kolmogorov quotient. -/
theorem preimage_image_mk_of_isOpen {U : Set X} (hU : IsOpen U) :
    (mk : X → SeparationQuotient X) ⁻¹' (mk '' U) = U := by
  ext x
  constructor
  · rintro ⟨y, hy, hyx⟩
    exact ((SeparationQuotient.mk_eq_mk.1 hyx).mem_open_iff hU).1 hy
  · exact fun hx ↦ ⟨x, hx, rfl⟩

/-- The preimage of a compact set of the Kolmogorov quotient is compact. -/
theorem isCompact_preimage_mk {s : Set (SeparationQuotient X)} (hs : IsCompact s) :
    IsCompact ((mk : X → SeparationQuotient X) ⁻¹' s) := by
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover (fun i ↦ mk '' U i)
    (fun i ↦ isOpenMap_mk _ (hU i)) fun y hy ↦ by
      obtain ⟨x, rfl⟩ := surjective_mk y
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hy)
      exact mem_iUnion.2 ⟨i, x, hi, rfl⟩
  refine ⟨t, fun z hz ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (ht hz)
  obtain ⟨hit, hz'⟩ := mem_iUnion.1 hi
  have hzi : z ∈ U i := by
    rw [← preimage_image_mk_of_isOpen (hU i)]
    exact hz'
  exact mem_iUnion₂.2 ⟨i, hit, hzi⟩

/-- The Kolmogorov quotient of a quasi-sober space is quasi-sober. -/
theorem quasiSober_mk [QuasiSober X] : QuasiSober (SeparationQuotient X) where
  sober {S} hS hSc := by
    have hT : IsIrreducible ((mk : X → SeparationQuotient X) ⁻¹' S) := by
      obtain ⟨y, hy⟩ := hS.nonempty
      obtain ⟨x, rfl⟩ := surjective_mk y
      refine ⟨⟨x, hy⟩, fun u v hu hv ⟨a, haS, hau⟩ ⟨b, hbS, hbv⟩ ↦ ?_⟩
      obtain ⟨z, hzS, hzu, hzv⟩ := hS.2 (mk '' u) (mk '' v) (isOpenMap_mk _ hu)
        (isOpenMap_mk _ hv) ⟨mk a, haS, a, hau, rfl⟩ ⟨mk b, hbS, b, hbv, rfl⟩
      obtain ⟨w, rfl⟩ := surjective_mk z
      refine ⟨w, hzS, ?_, ?_⟩
      · rw [← preimage_image_mk_of_isOpen hu]; exact hzu
      · rw [← preimage_image_mk_of_isOpen hv]; exact hzv
    obtain ⟨x, hx⟩ := QuasiSober.sober hT (hSc.preimage continuous_mk)
    refine ⟨mk x, ?_⟩
    rw [isGenericPoint_def] at hx ⊢
    refine subset_antisymm ?_ ?_
    · exact hSc.closure_subset_iff.2 (singleton_subset_iff.2
        (by have : x ∈ closure {x} := subset_closure rfl
            rw [hx] at this; exact this))
    · intro y hy
      obtain ⟨z, rfl⟩ := surjective_mk y
      have hz : z ∈ closure {x} := by rw [hx]; exact hy
      have := image_closure_subset_closure_image continuous_mk ⟨z, hz, rfl⟩
      simpa using this

/-- The Kolmogorov quotient of a core-compact space is core-compact. -/
theorem coreCompact_mk [CoreCompactSpace X] : CoreCompactSpace (SeparationQuotient X) where
  exists_wayBelowOpen U hU y hy := by
    obtain ⟨x, rfl⟩ := surjective_mk y
    obtain ⟨V, hV, hxV, hVU, hcov⟩ := CoreCompactSpace.exists_wayBelowOpen
      (mk ⁻¹' U) (hU.preimage continuous_mk) x hy
    refine ⟨mk '' V, isOpenMap_mk _ hV, ⟨x, hxV, rfl⟩, ?_⟩
    refine ⟨?_, fun 𝒰 h𝒰 hcover ↦ ?_⟩
    · rintro _ ⟨v, hv, rfl⟩
      exact hVU hv
    · obtain ⟨ℱ, hℱ, hfin, hsub⟩ := hcov ((fun W ↦ mk ⁻¹' W) '' 𝒰)
        (by rintro _ ⟨W, hW, rfl⟩; exact (h𝒰 W hW).preimage continuous_mk)
        (fun z hz ↦ by
          obtain ⟨W, hW, hzW⟩ := mem_sUnion.1 (hcover hz)
          exact ⟨_, ⟨W, hW, rfl⟩, hzW⟩)
      refine ⟨(fun A ↦ mk '' A) '' ℱ, ?_, hfin.image _, ?_⟩
      · rintro _ ⟨A, hA, rfl⟩
        obtain ⟨W, hW, rfl⟩ := hℱ hA
        change mk '' (mk ⁻¹' W) ∈ 𝒰
        rwa [surjective_mk.image_preimage]
      · rintro _ ⟨v, hv, rfl⟩
        obtain ⟨A, hA, hvA⟩ := mem_sUnion.1 (hsub hv)
        exact ⟨_, ⟨A, hA, rfl⟩, v, hvA, rfl⟩

/-- Local compactness of the Kolmogorov quotient gives local compactness of the space. -/
theorem locallyCompact_of_mk [LocallyCompactSpace (SeparationQuotient X)] :
    LocallyCompactSpace X where
  local_compact_nhds x n hn := by
    have hU : mk '' interior n ∈ 𝓝 (mk x : SeparationQuotient X) :=
      isOpenMap_mk.image_mem_nhds (interior_mem_nhds.2 hn)
    obtain ⟨s, hs, hsU, hsc⟩ := LocallyCompactSpace.local_compact_nhds (mk x) _ hU
    refine ⟨mk ⁻¹' s, continuous_mk.continuousAt.preimage_mem_nhds hs, ?_,
      isCompact_preimage_mk hsc⟩
    calc mk ⁻¹' s ⊆ mk ⁻¹' (mk '' interior n) := preimage_mono hsU
      _ = interior n := preimage_image_mk_of_isOpen isOpen_interior
      _ ⊆ n := interior_subset

/-- The Kolmogorov quotient of a locally compact space is locally compact. -/
theorem locallyCompact_mk [LocallyCompactSpace X] :
    LocallyCompactSpace (SeparationQuotient X) where
  local_compact_nhds y n hn := by
    obtain ⟨x, rfl⟩ := surjective_mk y
    obtain ⟨s, hs, hsn, hsc⟩ := LocallyCompactSpace.local_compact_nhds x (mk ⁻¹' n)
      (continuous_mk.continuousAt hn)
    exact ⟨mk '' s, isOpenMap_mk.image_mem_nhds hs, image_subset_iff.2 hsn,
      hsc.image continuous_mk⟩

/-- If the Kolmogorov quotient is Baire then so is the space. -/
theorem baire_of_mk [BaireSpace (SeparationQuotient X)] : BaireSpace X where
  baire_property f hfo hfd := by
    have hg : Dense (⋂ n, (mk '' f n : Set (SeparationQuotient X))) :=
      dense_iInter_of_isOpen (fun n ↦ isOpenMap_mk _ (hfo n)) fun n ↦
        (surjective_mk.denseRange.dense_image continuous_mk (hfd n))
    have := hg.preimage isOpenMap_mk
    simpa [preimage_iInter, preimage_image_mk_of_isOpen (hfo _)] using this

/-- A quasi-sober core-compact space is locally compact. -/
theorem locallyCompact_of_quasiSober_coreCompact [QuasiSober X] [CoreCompactSpace X] :
    LocallyCompactSpace X := by
  have := quasiSober_mk (X := X)
  have : SoberSpace (SeparationQuotient X) := sober_of_quasiSober
  have := coreCompact_mk (X := X)
  have := locallyCompactSpace_of_sober_of_coreCompact (X := SeparationQuotient X)
  exact locallyCompact_of_mk

/-- A quasi-sober locally compact space is a Baire space. -/
theorem baire_of_quasiSober_locallyCompact [QuasiSober X] [LocallyCompactSpace X] :
    BaireSpace X := by
  have := quasiSober_mk (X := X)
  have : SoberSpace (SeparationQuotient X) := sober_of_quasiSober
  have : WellFilteredSpace (SeparationQuotient X) := wellFilteredSpace_of_soberSpace
  have := locallyCompact_mk (X := X)
  have := baireSpace_of_locallyCompact_of_wellFiltered (X := SeparationQuotient X)
  exact baire_of_mk

end TopologyByExample.SatB
