/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Inducing.Finite
public import TopologyByExample.Theorems.Transversal.Inducing.Quotient
public import TopologyByExample.Theorems.AlphaRigidity.First
import TopologyByExample.Theorems.QuotientPointProperties

/-!
# Finite fibres alone do not suffice under 𝔭 = 𝔠

Start with a compact Hausdorff example in the first α-gap. Give countably many
of its points finite sets of copies. The Kolmogorov quotient still has α₁.₅,
but the resulting compact space fails the full transversal dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology SeparationQuotient
open scoped Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics KolmogorovQuotient

/-- Under 𝔭 = 𝔠 the full dichotomy need not lift even through the Kolmogorov
quotient of a compact α₂ space with finite indistinguishability classes. Only
countably many classes have more than one element, and their sizes are unbounded. -/
theorem exists_finite_quotient_not_full (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ Space .two X ∧
      ¬FullTransversalDichotomy X ∧ T2Space (SeparationQuotient X) ∧
      Space .half (SeparationQuotient X) ∧ FullTransversalDichotomy (SeparationQuotient X) ∧
      (∀ z : SeparationQuotient X, (mk ⁻¹' {z}).Finite) ∧
      {z : SeparationQuotient X | ¬(mk ⁻¹' {z}).Subsingleton}.Countable ∧
      ∀ d, ∃ z : SeparationQuotient X, ¬ Nonempty ((mk ⁻¹' {z}) ↪ Fin d) := by
  obtain ⟨Y, _, _, _, _, _, _, _, hh, hn⟩ :=
    BranchPromises.exists_compact_hereditary_half_not_one h
  obtain ⟨X, _, f, hf, hs, hfin, hc, hb⟩ := exists_finite_inducing_not_full (half_two hh) hn
  let q : SeparationQuotient X → Y := f ∘ mkSection
  have he : IsEmbedding q := (hf.comp isInducing_mkSection).isEmbedding
  have hq : Space .half (SeparationQuotient X) := of_embedding he
  have hfull := full_of_half hq
  have hsub (z : SeparationQuotient X) : mk ⁻¹' {z} ⊆ f ⁻¹' {q z} := by
    intro x hx
    change mk x = z at hx
    subst z
    exact (hf.inseparable_iff.mpr (mk_eq_mk.mp (mk_mkSection _).symm)).eq
  refine ⟨X, inferInstance, ⟨hf.isCompact_iff.mpr ?_⟩, alphaTwo_iff.mp (half_two hq),
    hb, he.t2Space, hq, hfull, fun z ↦ (hfin _).subset (hsub z), ?_, ?_⟩
  · rw [image_univ, hs.range_eq]
    exact isCompact_univ
  · refine (hc.preimage (f := q) he.injective).mono ?_
    intro z hz
    change ¬(f ⁻¹' {q z}).Subsingleton
    exact fun h ↦ hz (h.anti (hsub z))
  intro d
  by_contra! hbd
  exact hb (hfull.of_inducing isInducing_mk hbd)

end TopologyByExample.Alpha
