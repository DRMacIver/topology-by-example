/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CuratedPruningPass2
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.TightnessNetworkBounds
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.SampleTrivialResolutions
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces

/-!
# Obstructions from the Stone–Čech compactification of the naturals

Each restriction is tested on the embedded compactum, so no separation
assumption is needed on the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- A one-point compactification retains the infinite cardinal of the discrete part. -/
theorem FortTwoToC.cardinality : #FortTwoToC.Space = 2 ^ 𝔠 := by
  let e : FortTwoToC.Space ≃ Option (Set ℝ) :=
    Equiv.optionCongr (WithTopology.equiv (Set ℝ) ⊥)
  rw [mk_congr e, mk_option, mk_set, mk_real,
    add_one_eq (aleph0_lt_continuum.trans (Cardinal.cantor 𝔠)).le]

namespace ContainsBetaNat

universe u
variable {X : Type u} [TopologicalSpace X] [h : ContainsBetaNat X]

/-- A space containing βℕ has cardinal at least two to the continuum. -/
theorem size : ¬ #X < 2 ^ 𝔠 := by
  obtain ⟨f, hf⟩ := h.out
  have hle : lift.{u} #(Ultrafilter ℕ) ≤ lift.{0} #X :=
    lift_mk_le'.mpr ⟨⟨f, hf.injective⟩⟩
  rw [UltrafilterCardinalities.stoneCech, lift_power, lift_ofNat, lift_continuum,
    lift_uzero] at hle
  exact hle.not_gt

/-- The discrete subspace of size continuum rules out countable spread. -/
theorem not_spread : ¬ CountableSpread X := by
  intro _
  obtain ⟨f, hf⟩ := h.out
  have := countableSpread_of_embedding hf
  obtain ⟨s, hd, hs⟩ := StoneCechNaturals.exists_discreteTopology_continuum_le_mk
  have hc := CountableSpread.out s (isDiscrete_iff_discreteTopology.mpr hd)
  exact aleph0_lt_continuum.not_ge (hs.trans (mk_le_aleph0_iff.mpr hc.to_subtype))

private theorem bad_points : ¬∀ x : Ultrafilter ℕ, IsGδ ({x} : Set (Ultrafilter ℕ)) := by
  intro hp
  have := firstCountable_of_countablyCompact_of_gdeltaPoints hp
  have : ContainsBetaNat (Ultrafilter ℕ) := ⟨id, IsEmbedding.id⟩
  exact containsBetaNat_not_radialSpace (X := Ultrafilter ℕ)
    CompactHausdorff.frechetUrysohn_radial

/-- Singletons cannot all be Gδ. -/
theorem not_points : ¬∀ x : X, IsGδ ({x} : Set X) := by
  obtain ⟨f, hf⟩ := h.out
  exact fun hp ↦ bad_points (gdeltaPoints_of_injective hf.continuous hf.injective hp)

/-- Local countability would make the compactum countable. -/
theorem not_locallyCountable : ¬ LocallyCountableSpace X := by
  intro _
  obtain ⟨f, hf⟩ := h.out
  have hc := SatN.LocallyCountableSpace.countable_of_isCompact (isCompact_range hf.continuous)
  have : Countable (Ultrafilter ℕ) := by
    have ht : Countable (range f) := hc.to_subtype
    exact (Equiv.ofInjective f hf.injective).injective.countable
  exact aleph0_lt_continuum.not_ge ((Cardinal.cantor 𝔠).le.trans (by
    rw [← UltrafilterCardinalities.stoneCech]
    exact mk_le_aleph0_iff.mpr this))

/-- Closed sets cannot all be Gδ. -/
theorem not_gdelta : ¬GDeltaSpace X := by
  intro _
  obtain ⟨f, hf⟩ := h.out
  have := GDeltaSpace.of_isInducing hf.isInducing
  exact bad_points GDeltaSpace.points

/-- A σ-locally finite network on the compact subspace would make closed sets Gδ. -/
theorem not_network : ¬SigmaLocallyFiniteNetwork X := by
  intro _
  obtain ⟨f, hf⟩ := h.out
  have := SigmaLocallyFiniteNetwork.of_isInducing hf.isInducing
  have : GDeltaSpace (Ultrafilter ℕ) := GDeltaSpace.of_network
  exact bad_points GDeltaSpace.points

/-- The Hausdorff subspace would have at most one non-isolated point. -/
theorem not_door : ¬DoorSpace X := by
  intro _
  obtain ⟨f, hf⟩ := h.out
  have := DoorSpace.of_embedding hf
  have hn : ¬DiscreteTopology (Ultrafilter ℕ) :=
    fun _ ↦ bad_points fun _ ↦ (isOpen_discrete _).isGδ
  have := DoorSpace.almostDiscrete hn
  exact StoneCechNaturals.not_scatteredSpace SampleTrivialResolutions.scattered_of_almostDiscrete

/-- Novák's subspace of βℕ is countably compact and noncompact. -/
theorem not_stronglyKC : ¬StronglyKCSpace X := by
  intro _
  obtain ⟨f, hf⟩ := h.out
  have := stronglyKC_of_embedding hf
  let g : NovakSpace.Carrier → Ultrafilter ℕ := Subtype.val
  have hg : IsEmbedding g := IsEmbedding.subtypeVal
  have hc := StronglyKCSpace.out _ (CountablyCompactSpace.isCountablyCompact_univ.image
    hg.continuous)
  exact NovakSpace.not_compactSpace ⟨hg.isCompact_iff.mpr hc.isCompact⟩

end ContainsBetaNat

end TopologyByExample
