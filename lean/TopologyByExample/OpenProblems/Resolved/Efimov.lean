/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.Resolved.EfimovSequences
public import TopologyByExample.Axioms.LeafBundle001
import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# An Efimov space from Martin's axiom

Dow and Shelah (*An Efimov space from Martin's Axiom*) proved that if the bounding number `𝔟` equals
the continuum, then there is an infinite compact Hausdorff space which has no nontrivial convergent
sequences and contains no copy of `βℕ`. The space has the stronger property that it does not map
continuously onto the cube `[0, 1]^{ω₁}`. Martin's axiom implies `𝔟 = 𝔠`, so it is consistent with
Martin's axiom and the failure of the continuum hypothesis that such spaces exist, and in fact
their existence follows from Martin's axiom.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CoherentEfimov

open CardinalCharacteristics

/-- If the bounding number is the continuum, then there is a tree of coherent sequences whose space
of branches is infinite and has no nontrivial convergent sequences. -/
theorem exists_branches (hbc : CardinalCharacteristics.boundingNumber = 𝔠) :
    ∃ (Ω : Type) (_ : LinearOrder Ω) (_ : WellFoundedLT Ω) (h : Ω → Set Ω), Bounding Ω ∧
      Infinite (Branches h) ∧ ¬ HasNontrivialConvergentSequence (Branches h) := by
  let Ω : Type := (𝔠 : Cardinal.{0}).ord.ToType
  have : NoMaxOrder Ω := Cardinal.noMaxOrder aleph0_le_continuum
  have hΩ : #Ω = 𝔠 := by simp [Ω]
  have hlt : ∀ α : Ω, #(Iio α) < 𝔠 := fun α ↦ (mk_Iio_lt α (by simp [Ω])).trans_eq hΩ
  have hb : Bounding Ω := by
    intro α F
    obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
      (F := range F) (mk_range_le.trans_lt ((hlt α).trans_eq hbc.symm))
    exact ⟨g, fun β ↦ hg _ (mem_range_self β)⟩
  have hcof : ∀ S : Set Ω, S.Countable → ∃ β, ∀ x ∈ S, x < β := by
    intro S hS
    have h1 : ¬ IsCofinal S := fun h ↦ by
      have h2 := (Order.cof_le h).trans hS.le_aleph0
      rw [Ordinal.cof_toType, ← two_power_aleph0] at h2
      exact h2.not_gt (lt_cof_ord_power le_rfl (by norm_num))
    obtain ⟨b, hb⟩ := BddAbove.of_not_isCofinal h1
    obtain ⟨β, hβ⟩ := exists_gt b
    exact ⟨β, fun x hx ↦ (hb hx).trans_lt hβ⟩
  obtain ⟨φ⟩ : Nonempty (Ω ≃ Ω × (ℕ → Ω)) := by
    refine Cardinal.eq.mp ?_
    simp [hΩ, continuum_power_aleph0]
  let h : Ω → Set Ω := fun α ↦ range (φ α).2
  have hh : ∀ (S : Set Ω) (β : Ω), S.Countable → S.Nonempty → ∃ α, β ≤ α ∧ h α = S := by
    intro S β hS hne
    obtain ⟨f, rfl⟩ := hS.exists_eq_range hne
    by_contra! h1
    have h2 : ∀ x : Ω, φ.symm (x, f) ∈ Iio β := fun x ↦ by
      by_contra h3
      exact h1 _ (not_lt.mp h3) (by simp [h])
    have h3 : #Ω ≤ #(Iio β) := mk_le_of_injective (f := fun x ↦ ⟨φ.symm (x, f), h2 x⟩)
      fun x y hxy ↦ by simpa using congrArg Subtype.val hxy
    exact (h3.trans_lt (hlt β)).ne hΩ
  have hinf : ∃ α : Ω, (Iio α).Infinite := by
    have : Infinite Ω := infinite_iff.mpr (hΩ ▸ aleph0_le_continuum)
    obtain ⟨β, hβ⟩ := hcof (range (Infinite.natEmbedding Ω)) (countable_range _)
    exact ⟨β, (infinite_range_of_injective (Infinite.natEmbedding Ω).injective).mono hβ⟩
  exact ⟨Ω, inferInstance, inferInstance, h, hb, infinite_branches hb hinf,
    not_hasNontrivialConvergentSequence hb hcof hh⟩

/-- If the bounding number is the continuum, then there is an infinite compact Hausdorff space
without nontrivial convergent sequences whose countable subsets have countable local π-bases in
their closures. -/
theorem exists_space (hbc : CardinalCharacteristics.boundingNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ Infinite X ∧
      ¬ HasNontrivialConvergentSequence X ∧ CountableLocalPiBases X := by
  obtain ⟨Ω, _, _, h, hb, hinf, hseq⟩ := exists_branches hbc
  exact ⟨Branches h, inferInstance, compactSpace_branches hb h, t2Space_branches h, hinf, hseq,
    countableLocalPiBases_branches hb h⟩

/-- Martin's axiom implies that the bounding number is the continuum. -/
theorem boundingNumber_eq_of_martinsAxiom (h : SetTheory.MartinsAxiom) :
    CardinalCharacteristics.boundingNumber = 𝔠 :=
  boundingNumber_eq_continuum_of_p_eq_c
    (SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred
      (SetTheory.martinsAxiomSigmaCentred_of_martinsAxiom h))

/-- TBE-OP-0289: Martin's axiom and the failure of the continuum hypothesis do not imply that every
infinite compact Hausdorff space without nontrivial convergent sequences contains a copy of
`βℕ`. -/
theorem op0289 (h : SetTheory.MartinsAxiomKappa (aleph 1) ∧ (𝔠 : Cardinal.{0}) = aleph 2) :
    ¬ CompactaAndHomogeneity.HartEfimovMaNotCh := by
  intro H
  have hMA := Forcing.martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2 h
  obtain ⟨X, _, h1, h2, h3, h4, h5⟩ := exists_space (boundingNumber_eq_of_martinsAxiom hMA.1)
  exact h5.not_containsBetaNat (H hMA X h1 h2 h3 h4)

/-- TBE-OP-3039: Martin's axiom and the failure of the continuum hypothesis do not imply that every
infinite compact Hausdorff space without nontrivial convergent sequences maps continuously onto the
cube `[0, 1]^{ω₁}`. -/
theorem op3039 (h : SetTheory.MartinsAxiomKappa (aleph 1) ∧ (𝔠 : Cardinal.{0}) = aleph 2) :
    ¬ CompactaAndHomogeneity.HartEfimovMaMapsOntoCubeAleph1 := by
  intro H
  have hMA := Forcing.martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2 h
  obtain ⟨X, _, h1, h2, h3, h4, h5⟩ := exists_space (boundingNumber_eq_of_martinsAxiom hMA.1)
  obtain ⟨ι, hι, f, hf, hs⟩ := H hMA X h1 h2 h3 h4
  have : Uncountable ι := by
    rw [← aleph0_lt_mk_iff, hι]
    exact aleph0_lt_aleph_one
  have hle : #ι ≤ #(ℕ → Bool) := by
    rw [hι]
    simpa using aleph_one_le_continuum
  obtain ⟨g⟩ := hle
  have : TopologicalSpace.SeparableSpace (ι → unitInterval) :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective g g.injective
  exact h5.not_surjective hf hs

end TopologyByExample.OpenProblems.Resolved.CoherentEfimov
