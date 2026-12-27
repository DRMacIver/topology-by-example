/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleWeight
public import TopologyByExample.Spaces.MichaelScaleSingle
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CoverPairs

/-!
# Local tests and selection principles for the powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open Cardinal CardinalCharacteristics Cardinals Cardinals.Standard
open MichaelModification ScaleSets CoverGames SelectionPrinciples

namespace Scale

variable (s : Scale) (I : Type)

theorem dense_isolated_power [Finite I] (hd : Dense s.family.codes) :
    DenseIsolatedPoints (s.Power I) := by
  have he : Dense (s.family.codes \ finiteSupport) :=
    hd.mono fun x hx ↦ ⟨hx, disjoint_left.mp s.family.disjoint hx⟩
  let D := isolated finiteSupport s.family.codes
  have hm : DenseRange (Subtype.val : D → s.Space) := by
    simpa [DenseRange] using dense_isolated he
  apply (DenseRange.piMap fun _ : I ↦ hm).mono
  rintro _ ⟨z, rfl⟩
  change IsOpen ({fun i ↦ (z i).val} : Set (s.Power I))
  have heq : {fun i ↦ (z i).val} = ⋂ i : I, (fun w : s.Power I ↦ w i) ⁻¹' {(z i).val} := by
    ext w
    simp only [mem_iInter, mem_preimage, mem_singleton_iff, funext_iff]
  rw [heq]
  exact isOpen_iInter_of_finite fun i ↦
    (open_singleton (z i).property).preimage (continuous_apply i)

theorem no_isolated [Infinite I] : ¬HasIsolatedPoint (s.Power I) :=
  fun h ↦ hasIsolatedPoint_iff_not_perfectSpace.mp h (s.perfect I)

theorem not_pi [Uncountable I] : ¬CountablePiCharacter (s.Power I) := by
  have : T2Space s.Space := hausdorff
  have := s.nontrivial
  intro h
  exact (show ℵ₀ < #I from aleph0_lt_mk).not_ge
    ((coords_le_power I s.Space).2.1.trans_eq (piCharacter_eq_aleph0_iff.mpr h))

theorem not_gdelta_points [Uncountable I] : ¬∀ x : s.Power I, IsGδ ({x} : Set (s.Power I)) := by
  have : T2Space s.Space := hausdorff
  have := s.nontrivial
  intro h
  exact (show ℵ₀ < #I from aleph0_lt_mk).not_ge
    ((coords_le_power I s.Space).2.2.trans_eq (pseudocharacter_eq_aleph0_iff.mpr h))

theorem weight_c (hc : #I ≤ 𝔠) : WeightAtMostContinuum (s.Power I) :=
  weight_le_continuum_iff.mp ((s.weight_upper I).trans (max_le boundingNumber_le_continuum hc))

variable [Nonempty I]

theorem not_baire (hd : ¬Dense s.family.codes) : ¬BaireSpace (s.Power I) :=
  fun h ↦ hd ((baire_iff s I).mp h)

theorem small_lindelof [Finite I] (hb : boundingNumber = ℵ₁) : LindelofSpace (s.Power I) :=
  (s.lindelof_iff I).mpr ⟨inferInstance, hb⟩

theorem large_not_lindelof (hb : ¬boundingNumber = ℵ₁) : ¬LindelofSpace (s.Power I) :=
  fun h ↦ hb ((s.lindelof_iff I).mp h).2

theorem large_not_hurewicz (hb : ¬boundingNumber = ℵ₁) : ¬OmegaHurewicz (s.Power I) :=
  fun h ↦ s.large_not_lindelof I hb h.hurewicz.lindelof

theorem large_not_rothberger (hb : ¬boundingNumber = ℵ₁) :
    ¬Wins .omega .one .sequence (s.Power I) :=
  fun h ↦ s.large_not_lindelof I hb (menger_lindelof h.finite.point_finite)

end Scale

end TopologyByExample.MichaelScale
