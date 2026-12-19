/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTestTightness
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SpreadDimension
import all TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.Consolidated.GeneralLayer013
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.SpreadDensity
import TopologyByExample.Theorems.LeafBundle027
import all TopologyByExample.Theorems.NetworkMultiplicity
import Mathlib.Tactic.TypeStar

/-!
# Countable spread and transfinite convergence

If points can be separated locally, a covering lemma for spaces of countable spread
places the limit of a well-ordered net in the closure of a countable subset of its
range. Pseudoradiality then yields countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialSpread

open CompactRadialLayers CardinalFunctions.CountableSpread

variable {X : Type*} [TopologicalSpace X] [CountableSpread X]

private theorem tight [RadialMore.Pseudo X]
    (h : ∀ x : X, ∃ H ∈ 𝓝 x, ∀ y ∈ H, ¬ Inseparable y x →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ y ∈ U ∧ x ∈ V ∧ Disjoint U V) :
    CountablyTightSpace X := by
  classical
  apply tight_of_closed
  intro A ha
  apply RadialMore.Pseudo.out
  intro S _ _ _ hs x hx
  by_contra hxa
  obtain ⟨H, hh, hsep⟩ := h x
  have hne (y) (hy : y ∈ S ∩ H) : ¬ Inseparable y x := by
    intro he
    exact hxa (ha _ (singleton_subset_iff.mpr (hs hy.1)) (countable_singleton y)
      he.specializes.mem_closure)
  choose! U V hu hv hyu hxv hd using fun y (hy : y ∈ S ∩ H) ↦ hsep y hy.2 (hne y hy)
  obtain ⟨B, hb, hc, hcov⟩ := exists_countable_cover CountableSpread.out (S ∩ H) U
    (fun y hy ↦ ⟨hu y hy, hyu y hy⟩)
  have : Countable B := hc.to_subtype
  choose s ht using fun y : B ↦ eventually_atTop.mp
    (hx.eventually ((hv _ (hb y.property)).eventually_mem (hxv _ (hb y.property))))
  let C := range fun y ↦ (s y).val
  have hxb : x ∈ (closure B)ᶜ := fun h ↦ hxa (ha B (hb.trans (inter_subset_left.trans hs)) hc h)
  have hxc : x ∈ (closure C)ᶜ := fun h ↦ hxa
    (ha C (range_subset_iff.mpr fun y ↦ hs (s y).property) (countable_range _) h)
  obtain ⟨b, hbound⟩ := eventually_atTop.mp
    (hx.eventually (isClosed_closure.isOpen_compl.eventually_mem hxc))
  obtain ⟨a, hab, haH, hna⟩ := ((eventually_ge_atTop b).and
    (hx.eventually (show ∀ᶠ z in 𝓝 x, z ∈ H ∩ (closure B)ᶜ from
      inter_mem hh (isClosed_closure.isOpen_compl.mem_nhds hxb)))).exists
  obtain ⟨y, hy, hay⟩ := mem_iUnion₂.mp ((hcov ⟨a.property, haH⟩).resolve_left hna)
  have hsb : s ⟨y, hy⟩ ≤ b := le_of_not_ge fun h ↦ hbound _ h
    (subset_closure (show (s ⟨y, hy⟩).val ∈ C from ⟨⟨y, hy⟩, rfl⟩))
  exact disjoint_left.mp (hd _ (hb hy)) hay (ht ⟨y, hy⟩ a (hsb.trans hab))

/-- In an R₁ pseudoradial space countable spread implies countable tightness. -/
theorem tight_r1 [RadialMore.Pseudo X] [R1Space X] : CountablyTightSpace X :=
  tight fun _ ↦ ⟨univ, univ_mem, fun _ _ h ↦ r1_separation h⟩

/-- Local Hausdorffness suffices for the countable tightness bound. -/
theorem tight_local [RadialMore.Pseudo X] [LocallyHausdorffSpace X] : CountablyTightSpace X := by
  apply tight
  intro x
  obtain ⟨K, hk, hK⟩ := LocallyHausdorffSpace.out x
  obtain ⟨H, hs, ho, hx⟩ := mem_nhds_iff.mp hk
  have : T2Space H := (IsEmbedding.inclusion hs).t2Space
  refine ⟨H, ho.mem_nhds hx, fun y hy h ↦ ?_⟩
  obtain ⟨U, V, hu, hv, hyu, hxv, hd⟩ := t2_separation
    (show (⟨y, hy⟩ : H) ≠ ⟨x, hx⟩ from fun he ↦
      h ((show y = x from congrArg Subtype.val he) ▸ .refl _))
  exact ⟨_, _, ho.isOpenEmbedding_subtypeVal.isOpenMap U hu,
    ho.isOpenEmbedding_subtypeVal.isOpenMap V hv, mem_image_of_mem _ hyu,
    mem_image_of_mem _ hxv, disjoint_image_of_injective Subtype.val_injective hd⟩

/-- In an R₁ space of countable spread, radiality implies the Fréchet–Urysohn property. -/
theorem frechet_r1 [RadialSpace X] [R1Space X] : FrechetUrysohnSpace X := by
  have := RadialMore.pseudo_radial (X := X)
  have := tight_r1 (X := X)
  exact CompactHausdorff.radial_countablyTight_frechetUrysohn

open Cardinal hiding univ

variable [RadialSpace X]

/-- Countable classes suffice for the continuum bound on an R₁ space. -/
theorem cardinality_r1 [R1Space X] (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) :
    #X ≤ 𝔠 := by
  refine QuotientCardinality.lift_bound aleph0_le_continuum ?_ hf
  have : CountableSpread (SeparationQuotient X) :=
    countableSpread_of_embedding KolmogorovQuotient.isEmbedding_mkSection
  have : FrechetUrysohnSpace X := frechet_r1
  have : FrechetUrysohnSpace (SeparationQuotient X) :=
    KolmogorovQuotient.isEmbedding_mkSection.isInducing.frechetUrysohnSpace
  have : UniqueSequentialLimitsSpace (SeparationQuotient X) :=
    ⟨fun ha hb ↦ tendsto_nhds_unique ha hb⟩
  exact PiBounds.sequential SpreadDensity.r1

variable [CountableDimensionalSpace X]

/-- Apply the radial bound on the zero-dimensional pieces. -/
theorem cardinality (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : #X ≤ 𝔠 := by
  obtain ⟨A, hA, hd⟩ := CountableDimensionalSpace.out (X := X)
  have hcard (n : ℕ) : #(A n) ≤ 𝔠 := by
    have := hd n
    have : CountableSpread (A n) := countableSpread_of_embedding IsEmbedding.subtypeVal
    have : RadialSpace (A n) := CompactHausdorff.radial_of_isEmbedding IsEmbedding.subtypeVal
    refine cardinality_r1 fun x ↦ ((hf x.val).preimage Subtype.val_injective).mono fun y hy ↦ ?_
    exact (show Inseparable y x from hy).map continuous_subtypeVal
  have h := mk_iUnion_le_lift A
  simp only [hA, mk_univ, lift_uzero, mk_nat, lift_aleph0] at h
  exact h.trans (mul_le_of_le aleph0_le_continuum aleph0_le_continuum (ciSup_le' hcard))

/-- The radial continuum bound with T₀ separation. -/
theorem cardinality_t0 [T0Space X] : #X ≤ 𝔠 :=
  cardinality fun x ↦ (countable_singleton x).mono fun y hy ↦ (show Inseparable y x from hy).eq

/-- The radial continuum bound with an abelian homeomorphism group. -/
theorem cardinality_abelian [AbelianHomeomorphismGroup X] : #X ≤ 𝔠 :=
  cardinality NetworkMultiplicity.abelian

/-- The radial continuum bound with countably many homeomorphisms. -/
theorem cardinality_countable [CountableHomeomorphismGroup X] : #X ≤ 𝔠 :=
  cardinality NetworkMultiplicity.countable

/-- The radial continuum bound with a torsion homeomorphism group. -/
theorem cardinality_torsion [TorsionHomeomorphismGroup X] : #X ≤ 𝔠 :=
  cardinality NetworkMultiplicity.torsion

/-- The radial continuum bound with a countable dispersion set. -/
theorem cardinality_dispersion [HasCountableDispersionSet X] : #X ≤ 𝔠 :=
  cardinality NetworkMultiplicity.dispersion

end TopologyByExample.RadialSpread
