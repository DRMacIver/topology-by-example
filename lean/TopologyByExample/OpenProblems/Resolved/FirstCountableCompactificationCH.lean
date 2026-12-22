/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.RemainderUniversality
import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.LindelofCharacterBound
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Embedding a first-countable compactum into a separable one

The compactum has weight at most the continuum. Under CH, if nonempty, it is
a continuous image of ℕ*. Collapse each fiber of this surjection in βℕ to
obtain a compactification of the countable discrete space. Every singleton
in the remainder is Gδ there, hence Gδ in the compactification by deleting
countably many isolated points. Compactness yields first countability.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FirstCountableCompactificationCH

open BetaNatCompactification

private theorem points {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [FirstCountableTopology X] {f : StoneCechRemainder → X}
    (hf : Continuous f) (hs : Function.Surjective f) :
    FirstCountableTopology (BetaNatCompactification X f) := by
  have := compactSpace hs
  have := t2Space hf hs
  apply firstCountable_of_countablyCompact_of_gdeltaPoints
  rintro ⟨n | x⟩
  · exact (isOpen_singleton_natPt n).isGδ
  let e := remPt (f := f)
  have he := (isClosedEmbedding_remPt hf hs).isEmbedding
  obtain ⟨U, hu, hx⟩ := (IsGδ.singleton x).eq_iInter_nat
  choose V hv hV using fun i => he.isInducing.isOpen_iff.mp (hu i)
  have heq : e ⁻¹' (⋂ n, V n) = {x} := by
    rw [preimage_iInter]
    simp only [e, hV, hx]
  have hr : range e = ⋂ n : ℕ, ({natPt n}ᶜ : Set (BetaNatCompactification X f)) := by
    ext ⟨a | y⟩
    · exact iff_of_false (by rintro ⟨y, h⟩; exact natPt_ne_remPt a y h.symm)
        (fun h => mem_iInter.mp h a rfl)
    · exact iff_of_true (mem_range_self y)
        (mem_iInter.mpr fun n h => natPt_ne_remPt n y (Eq.symm h))
  have hg : IsGδ (range e) := hr.symm ▸ IsGδ.iInter fun n => IsGδ.compl_singleton _
  change IsGδ ({e x} : Set (BetaNatCompactification X f))
  rw [← image_singleton, ← heq, image_preimage_eq_inter_range]
  exact (IsGδ.iInter_of_isOpen hv).inter hg

/-- TBE-OP-0591 holds under CH by adjoining countably many isolated points. -/
theorem embed (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings1.PearlC01FirstCountableCompactEmbedsSepFcCompact := by
  intro X _ hc ht hfc
  cases isEmpty_or_nonempty X with
  | inl _ => exact ⟨X, inferInstance, id, hc, ht, inferInstance, hfc, IsEmbedding.id⟩
  | inr _ =>
    obtain ⟨B, hb, hw⟩ := (CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
      (CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof (X := X))).out
    have hle : topWeight X ≤ ℵ₁ :=
      (show topWeight X ≤ #B from csInf_le' ⟨B, hb, rfl⟩).trans (hw.trans_eq h)
    obtain ⟨f, hf, hs⟩ := RemainderUniversality.image hle
    exact ⟨BetaNatCompactification X f, inferInstance, remPt, compactSpace hs,
      t2Space hf hs, separableSpace hs, points hf hs,
      (isClosedEmbedding_remPt hf hs).isEmbedding⟩

/-- TBE-OP-3787 follows by forgetting compactness of the target. -/
theorem firstCountable (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings1.PearlC01FirstCountableCompactEmbedsSepFirstCount := by
  intro X _ hc ht hfc
  obtain ⟨Y, t, e, _, ht', hs, hfc', he⟩ := embed h X hc ht hfc
  exact ⟨Y, t, e, ht', hs, hfc', he⟩

/-- TBE-OP-3793 follows since the countable dense set is sequentially dense. -/
theorem sequential (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings1.PearlC34FirstCountableCompactEmbedsSeqSeparable := by
  intro X _ hc ht hfc
  obtain ⟨Y, t, e, ht', hs, hfc', he⟩ := firstCountable h X hc ht hfc
  obtain ⟨D, hd, hD⟩ := exists_countable_dense Y
  exact ⟨Y, t, e, D, ht', he, hd, eq_univ_of_forall fun y =>
    mem_closure_iff_seq_limit.mp (hD y)⟩

end TopologyByExample.OpenProblems.Resolved.FirstCountableCompactificationCH
