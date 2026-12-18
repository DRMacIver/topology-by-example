/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreRecognition
public import TopologyByExample.Theorems.QuotientWeight
public import TopologyByExample.Theorems.QuotientRadial
import all TopologyByExample.Theorems.NetworkMultiplicity

/-!
# Cardinality bounds lifted through the Kolmogorov quotient

When each indistinguishability class is at most countable, every infinite
bound on the number of classes is a bound on the whole space. Apply this to
separation and convergence assumptions on the quotient, independently of
which condition controls the multiplicities.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.QuotientCardinality

universe u

variable {X : Type u} [TopologicalSpace X]

/-- An infinite cardinal bound on the Kolmogorov quotient lifts through countable fibres. -/
theorem lift_bound {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ)
    (hq : #(SeparationQuotient X) ≤ κ)
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : #X ≤ κ := by
  have hm : #X ≤ #(SeparationQuotient X) * κ := by
    apply mk_le_mk_mul_of_mk_preimage_le SeparationQuotient.mk
    intro q
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk q
    refine le_trans (mk_le_mk_of_subset ?_) ((le_aleph0_iff_set_countable.mpr (hf x)).trans hk)
    exact fun _ hy ↦ SeparationQuotient.mk_eq_mk.mp hy
  exact hm.trans ((mul_le_mul' hq le_rfl).trans_eq (mul_eq_self hk))

section Compact

variable [CompactSpace X] [FirstCountableTopology X] [R0Space X]

/-- The compact first-countable R₀ bound under an abelian homeomorphism group. -/
theorem compact_abelian [AbelianHomeomorphismGroup X] : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum QuotientWeight.card_of_compact
    NetworkMultiplicity.abelian

/-- The compact first-countable R₀ bound under countably many homeomorphisms. -/
theorem compact_countable [CountableHomeomorphismGroup X] : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum QuotientWeight.card_of_compact
    NetworkMultiplicity.countable

/-- The compact first-countable R₀ bound under a torsion homeomorphism group. -/
theorem compact_torsion [TorsionHomeomorphismGroup X] : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum QuotientWeight.card_of_compact
    NetworkMultiplicity.torsion

/-- The compact first-countable R₀ bound under a countable dispersion set. -/
theorem compact_dispersion [HasCountableDispersionSet X] : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum QuotientWeight.card_of_compact
    NetworkMultiplicity.dispersion

end Compact

section Sequential

variable [SequentialSpace X] [R1Space X]

/-- The sequential R₁ bound under an abelian homeomorphism group. -/
theorem sequential_abelian [AbelianHomeomorphismGroup X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (QuotientWeight.card_of_sequential hd)
    NetworkMultiplicity.abelian

/-- The sequential R₁ bound under countably many homeomorphisms. -/
theorem sequential_countable [CountableHomeomorphismGroup X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (QuotientWeight.card_of_sequential hd)
    NetworkMultiplicity.countable

/-- The sequential R₁ bound under a torsion homeomorphism group. -/
theorem sequential_torsion [TorsionHomeomorphismGroup X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (QuotientWeight.card_of_sequential hd)
    NetworkMultiplicity.torsion

/-- The sequential R₁ bound under no nontrivial convergent sequence. -/
theorem sequential_sequence
    (hd : Cardinals.density X ≤ 𝔠)
    (hs : ¬ HasNontrivialConvergentSequence X) : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (QuotientWeight.card_of_sequential hd)
    (NetworkMultiplicity.sequence hs)

/-- The sequential R₁ bound under a countable dispersion set. -/
theorem sequential_dispersion [HasCountableDispersionSet X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (QuotientWeight.card_of_sequential hd)
    NetworkMultiplicity.dispersion

/-- The sequential R₁ bound under local countability. -/
theorem sequential_local [LocallyCountableSpace X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (QuotientWeight.card_of_sequential hd)
    FibreRecognition.countable_fibre

end Sequential

section Radial

variable [RadialSpace X] [SeparableSpace X] [R1Space X]

/-- The separable radial R₁ bound under an abelian homeomorphism group. -/
theorem radial_abelian [AbelianHomeomorphismGroup X] : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum QuotientRadial.radial_separable
    NetworkMultiplicity.abelian

/-- The separable radial R₁ bound under countably many homeomorphisms. -/
theorem radial_countable [CountableHomeomorphismGroup X] : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum QuotientRadial.radial_separable
    NetworkMultiplicity.countable

/-- The separable radial R₁ bound under a torsion homeomorphism group. -/
theorem radial_torsion [TorsionHomeomorphismGroup X] : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum QuotientRadial.radial_separable
    NetworkMultiplicity.torsion

/-- The separable radial R₁ bound under no nontrivial convergent sequence. -/
theorem radial_sequence
    (hs : ¬ HasNontrivialConvergentSequence X) : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum QuotientRadial.radial_separable
    (NetworkMultiplicity.sequence hs)

/-- The separable radial R₁ bound under a countable dispersion set. -/
theorem radial_dispersion [HasCountableDispersionSet X] : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum QuotientRadial.radial_separable
    NetworkMultiplicity.dispersion

end Radial

section Ccc

variable [CompactSpace X] [RadialSpace X] [R1Space X]

/-- The compact radial R₁ bound under an abelian homeomorphism group. -/
theorem ccc_abelian [AbelianHomeomorphismGroup X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (QuotientRadial.compact_radial_ccc hccc)
    NetworkMultiplicity.abelian

/-- The compact radial R₁ bound under countably many homeomorphisms. -/
theorem ccc_countable [CountableHomeomorphismGroup X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (QuotientRadial.compact_radial_ccc hccc)
    NetworkMultiplicity.countable

/-- The compact radial R₁ bound under a torsion homeomorphism group. -/
theorem ccc_torsion [TorsionHomeomorphismGroup X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (QuotientRadial.compact_radial_ccc hccc)
    NetworkMultiplicity.torsion

/-- The compact radial R₁ bound under a countable dispersion set. -/
theorem ccc_dispersion [HasCountableDispersionSet X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (QuotientRadial.compact_radial_ccc hccc)
    NetworkMultiplicity.dispersion

end Ccc

section Separable

variable [SeparableSpace X] [R1Space X]

/-- The separable R₁ bound under an abelian homeomorphism group. -/
theorem separable_abelian [AbelianHomeomorphismGroup X] : #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) QuotientRadial.separable
    NetworkMultiplicity.abelian

/-- The separable R₁ bound under countably many homeomorphisms. -/
theorem separable_countable [CountableHomeomorphismGroup X] : #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) QuotientRadial.separable
    NetworkMultiplicity.countable

/-- The separable R₁ bound under a torsion homeomorphism group. -/
theorem separable_torsion [TorsionHomeomorphismGroup X] : #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) QuotientRadial.separable
    NetworkMultiplicity.torsion

/-- The separable R₁ bound under no nontrivial convergent sequence. -/
theorem separable_sequence
    (hs : ¬ HasNontrivialConvergentSequence X) : #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) QuotientRadial.separable
    (NetworkMultiplicity.sequence hs)

/-- The separable R₁ bound under a countable dispersion set. -/
theorem separable_dispersion [HasCountableDispersionSet X] : #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) QuotientRadial.separable
    NetworkMultiplicity.dispersion

/-- The separable R₁ bound under local countability. -/
theorem separable_local [LocallyCountableSpace X] : #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) QuotientRadial.separable
    FibreRecognition.countable_fibre

end Separable

end TopologyByExample.QuotientCardinality
