/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadDimension
import TopologyByExample.Theorems.SpreadDensity
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Cardinals.TinyBundle006
import all TopologyByExample.Theorems.NetworkMultiplicity
import Mathlib.Tactic.TypeStar

/-!
# Continuum bounds on countable-dimensional spaces

Pass to one representative of each indistinguishability class on each
zero-dimensional piece. The resulting Hausdorff spaces admit continuum
bounds under hereditary Lindelöfness or countable spread and the
Fréchet–Urysohn property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.SpreadDimension

variable {X : Type*} [TopologicalSpace X] [CountableDimensionalSpace X]

private theorem bound
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable)
    (h : HereditarilyLindelofSpace X ∨ (CountableSpread X ∧ FrechetUrysohnSpace X)) :
    #X ≤ 𝔠 := by
  obtain ⟨A, hA, hd⟩ := CountableDimensionalSpace.out (X := X)
  have hcard (n : ℕ) : #(A n) ≤ 𝔠 := by
    have := hd n
    refine QuotientCardinality.lift_bound aleph0_le_continuum ?_ ?_
    · have emb := KolmogorovQuotient.isEmbedding_mkSection (X := A n)
      rcases h with h | ⟨hs, hu⟩
      · have : HereditarilyLindelofSpace (SeparationQuotient (A n)) :=
          ⟨fun _ _ ↦ emb.isLindelof_iff.mpr (HereditarilyLindelofSpace.isLindelof _)⟩
        have := countableSpread_of_hereditarilyLindelof (X := SeparationQuotient (A n))
        exact PiBounds.spread Cardinals.gdelta_points_of_hereditarilyLindelof
      · have : CountableSpread (SeparationQuotient (A n)) :=
          countableSpread_of_embedding (IsEmbedding.subtypeVal.comp emb)
        have : FrechetUrysohnSpace (SeparationQuotient (A n)) :=
          emb.isInducing.frechetUrysohnSpace
        have : UniqueSequentialLimitsSpace (SeparationQuotient (A n)) :=
          ⟨fun ha hb ↦ tendsto_nhds_unique ha hb⟩
        exact PiBounds.sequential SpreadDensity.r1
    · intro x
      refine ((hf x.val).preimage Subtype.val_injective).mono fun y hy ↦ ?_
      exact (show Inseparable y x from hy).map continuous_subtypeVal
  have h := mk_iUnion_le_lift A
  simp only [hA, mk_univ, lift_uzero, mk_nat, lift_aleph0] at h
  exact h.trans (mul_le_of_le aleph0_le_continuum aleph0_le_continuum (ciSup_le' hcard))

/-- Bound each piece using hereditary Lindelöfness of the representatives. -/
theorem of_hereditarilyLindelof [HereditarilyLindelofSpace X]
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : #X ≤ 𝔠 :=
  bound hf (.inl inferInstance)

/-- In the Fréchet–Urysohn case countable spread bounds the density of
each Hausdorff subspace, and hence its size. -/
theorem of_frechet [CountableSpread X] [FrechetUrysohnSpace X]
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : #X ≤ 𝔠 :=
  bound hf (.inr ⟨inferInstance, inferInstance⟩)

private theorem small_t0 {Y : Type*} [TopologicalSpace Y] [T0Space Y] (x : Y) :
    {y : Y | Inseparable y x}.Countable :=
  (countable_singleton x).mono fun y hy ↦ (show Inseparable y x from hy).eq

section HereditarilyLindelof

variable [HereditarilyLindelofSpace X]

/-- The hereditarily Lindelöf bound under T₀ separation. -/
theorem lindelof_t0 [T0Space X] : #X ≤ 𝔠 :=
  of_hereditarilyLindelof small_t0

/-- The hereditarily Lindelöf bound with an abelian homeomorphism group. -/
theorem lindelof_abelian [AbelianHomeomorphismGroup X] : #X ≤ 𝔠 :=
  of_hereditarilyLindelof NetworkMultiplicity.abelian

/-- The hereditarily Lindelöf bound with countably many homeomorphisms. -/
theorem lindelof_countable [CountableHomeomorphismGroup X] : #X ≤ 𝔠 :=
  of_hereditarilyLindelof NetworkMultiplicity.countable

/-- The hereditarily Lindelöf bound with a torsion homeomorphism group. -/
theorem lindelof_torsion [TorsionHomeomorphismGroup X] : #X ≤ 𝔠 :=
  of_hereditarilyLindelof NetworkMultiplicity.torsion

/-- The hereditarily Lindelöf bound with a countable dispersion set. -/
theorem lindelof_dispersion [HasCountableDispersionSet X] : #X ≤ 𝔠 :=
  of_hereditarilyLindelof NetworkMultiplicity.dispersion

/-- The hereditarily Lindelöf bound without injective convergent sequences. -/
theorem lindelof_sequence (hs : ¬ HasNontrivialConvergentSequence X) : #X ≤ 𝔠 :=
  of_hereditarilyLindelof (NetworkMultiplicity.sequence hs)

end HereditarilyLindelof

section Frechet

variable [CountableSpread X] [FrechetUrysohnSpace X]

/-- The Fréchet–Urysohn bound under T₀ separation. -/
theorem frechet_t0 [T0Space X] : #X ≤ 𝔠 :=
  of_frechet small_t0

/-- The Fréchet–Urysohn bound with an abelian homeomorphism group. -/
theorem frechet_abelian [AbelianHomeomorphismGroup X] : #X ≤ 𝔠 :=
  of_frechet NetworkMultiplicity.abelian

/-- The Fréchet–Urysohn bound with countably many homeomorphisms. -/
theorem frechet_countable [CountableHomeomorphismGroup X] : #X ≤ 𝔠 :=
  of_frechet NetworkMultiplicity.countable

/-- The Fréchet–Urysohn bound with a torsion homeomorphism group. -/
theorem frechet_torsion [TorsionHomeomorphismGroup X] : #X ≤ 𝔠 :=
  of_frechet NetworkMultiplicity.torsion

/-- The Fréchet–Urysohn bound with a countable dispersion set. -/
theorem frechet_dispersion [HasCountableDispersionSet X] : #X ≤ 𝔠 :=
  of_frechet NetworkMultiplicity.dispersion

end Frechet

end TopologyByExample.SpreadDimension
