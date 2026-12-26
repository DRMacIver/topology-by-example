/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BetaHalfLineCountableDimension
public import TopologyByExample.Spaces.MarkedAttachment
public import TopologyByExample.Spaces.MarkedCozero
import TopologyByExample.Spaces.BetaHalfLineDimension
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.PolishSpacesOperators
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Two half-line remainders joined by an isolated point

Choose a boundary point of a cozero set in the connected half-line
remainder. Require a single extra point in every neighbourhood of the
two copies of that boundary point. Disjoint cozero sets have disjoint
closures, but no disjoint zero sets can contain the copies of the
chosen cozero set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped Cardinal

namespace TopologyByExample.TwoHalfLineRemainders

/-- One copy of the Stone–Čech remainder of the half-line. -/
abbrev Part := BetaHalfLineRemainder.Space

/-- The disjoint sum before attaching the extra point. -/
abbrev Pair := Part ⊕ Part

/-- A nonempty proper cozero set in the connected remainder cannot be closed. -/
theorem exists_mark :
    ∃ p : Part, ∃ f : C(Part, ℝ), p ∈ closure {x | f x ≠ 0} ∧ f p = 0 := by
  have : Nontrivial Part := BetaHalfLineRemainder.nontrivial
  have : PreconnectedSpace Part := BetaHalfLineRemainder.preconnectedSpace
  obtain ⟨a, b, hab⟩ := exists_pair_ne Part
  obtain ⟨f, ha, hb, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
    isClosed_singleton (disjoint_singleton.mpr hab)
  let U := {x | f x ≠ 0}
  have h : ¬ closure U ⊆ U := by
    intro hs
    have hc : IsClopen U := ⟨isClosed_of_closure_subset hs, (cozero_ne f).isOpen⟩
    have hne : U.Nonempty := ⟨b, (hb (mem_singleton _)).trans_ne one_ne_zero⟩
    have hm : a ∈ U := (hc.eq_univ hne).symm ▸ mem_univ a
    exact hm (ha (mem_singleton _))
  obtain ⟨p, hp, hp'⟩ := not_subset.mp h
  exact ⟨p, f, hp, not_not.mp hp'⟩

/-- A point on the boundary of a cozero set in the remainder. -/
def mark : Part := Classical.choose exists_mark

/-- Mark the same point in both copies. -/
def marks : Set Pair := {Sum.inl mark, Sum.inr mark}

/-- Every neighbourhood of either mark contains the extra isolated point. -/
abbrev Space := UltrafilterAttachment.One marks

instance : Nontrivial Space := by
  have : Nontrivial Part := BetaHalfLineRemainder.nontrivial
  infer_instance

/-- The compact pair and the additional singleton cover the space. -/
theorem compactSpace : CompactSpace Space := UltrafilterAttachment.compact_singleton

/-- The compact Hausdorff sum and the open singleton yield the Baire property. -/
theorem baireSpace : BaireSpace Space :=
  UltrafilterAttachment.baire_singleton ((finite_singleton _).insert _).isClosed

/-- The pair embeds, and the singleton is open. -/
theorem t0Space : T0Space Space := UltrafilterAttachment.t0_singleton

/-- Every nonempty clopen part of the sum contains at least one mark. -/
theorem preconnectedSpace : PreconnectedSpace Space := by
  have : PreconnectedSpace Part := BetaHalfLineRemainder.preconnectedSpace
  apply UltrafilterAttachment.preconnected_of_hits
  rintro S hs ⟨x | y, hx⟩
  · have he := (hs.preimage continuous_inl).eq_univ ⟨x, hx⟩
    exact ⟨Sum.inl mark, show mark ∈ Sum.inl ⁻¹' S by rw [he]; trivial, Or.inl rfl⟩
  have he := (hs.preimage continuous_inr).eq_univ ⟨y, hx⟩
  exact ⟨Sum.inr mark, show mark ∈ Sum.inr ⁻¹' S by rw [he]; trivial, Or.inr rfl⟩

/-- A basis of the sum of size at most the continuum lifts to the attachment. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space := by
  have h := BetaHalfLineRemainder.weightAtMostContinuum
  have : WeightAtMostContinuum Pair := CompactHausdorff.weightAtMostContinuum_sum_iff.mpr ⟨h, h⟩
  exact UltrafilterAttachment.weightAtMostContinuum_singleton

/-- The space contains the whole first copy of the remainder. -/
theorem not_cardinalityAtMostContinuum : ¬ (#Space ≤ 𝔠) := by
  let f : Part → Space := fun x ↦ UltrafilterAttachment.base (Sum.inl x)
  have hi : Function.Injective f := Sum.inr_injective.comp Sum.inl_injective
  exact fun h ↦ BetaHalfLineRemainder.not_cardinalityAtMostContinuum
    ((Cardinal.mk_le_of_injective hi).trans h)

/-- An injective convergent sequence would give such a sequence in one copy. -/
theorem not_hasNontrivialConvergentSequence : ¬ HasNontrivialConvergentSequence Space := by
  apply UltrafilterAttachment.not_hasNontrivialConvergentSequence_singleton
  have h := BetaHalfLineRemainder.not_hasNontrivialConvergentSequence
  exact fun hs ↦ (CompactHausdorff.hasNontrivialConvergentSequence_sum_iff.mp hs).elim h h

/-- The two marks give multiplicity at most two at the additional point. -/
theorem dimAtMostOne : DimAtMostOneSpace Space := by
  have h := BetaHalfLineRemainder.dimAtMostOne
  have : DimAtMostOneSpace Pair := PolishSpaces.sum_dimAtMostOne_iff.mpr ⟨h, h⟩
  exact UltrafilterAttachment.dimAtMostOne_singleton (insert_nonempty _ _)
    ((finite_singleton _).insert _) (ncard_pair Sum.inl_ne_inr).le

/-- Combine the two countable decompositions and the extra singleton. -/
theorem countableDimensional : CountableDimensionalSpace Space := by
  have h := BetaHalfLineRemainder.countableDimensional
  have : CountableDimensionalSpace Pair :=
    PolishSpaces.sum_countableDimensional_iff.mpr ⟨h, h⟩
  exact UltrafilterAttachment.countableDimensional_singleton

/-- The F-space property passes first to the sum and then to the attachment. -/
theorem fSpace : FSpace Space := by
  have h := BetaHalfLineRemainder.fSpace
  have : FSpace Pair := CompactHausdorff.fSpace_sum_iff.mpr ⟨h, h⟩
  exact UltrafilterAttachment.fSpace


/-- The copies of the cozero set both approach marks, so disjoint
zero sets cannot contain them. -/
theorem not_zeroSetFSpace : ¬ ZeroSetFSpace Space := by
  obtain ⟨f, hp, hf⟩ := Classical.choose_spec exists_mark
  let U := {x | f x ≠ 0}
  let V : Set Pair := Sum.inl '' U
  let W : Set Pair := Sum.inr '' U
  have hv : IsCozero V := by
    let g : C(Pair, ℝ) := ⟨Sum.elim f (fun _ ↦ 0), f.continuous.sumElim continuous_const⟩
    convert cozero_ne g using 1
    ext (x | y) <;> simp [g, V, U]
  have hw : IsCozero W := by
    let g : C(Pair, ℝ) := ⟨Sum.elim (fun _ ↦ 0) f, continuous_const.sumElim f.continuous⟩
    convert cozero_ne g using 1
    ext (x | y) <;> simp [g, W, U]
  apply UltrafilterAttachment.not_zeroSetFSpace hv hw
  · exact disjoint_left.mpr fun _ ⟨_, _, he⟩ ⟨_, _, he'⟩ ↦ Sum.inl_ne_inr (he.trans he'.symm)
  · apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩
    simp [marks, show x ≠ mark from fun h ↦ hx (h ▸ hf)]
  · apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩
    simp [marks, show x ≠ mark from fun h ↦ hx (h ▸ hf)]
  · exact ⟨Sum.inl mark, image_closure_subset_closure_image continuous_inl
      (mem_image_of_mem _ hp), Or.inl rfl⟩
  exact ⟨Sum.inr mark, image_closure_subset_closure_image continuous_inr
    (mem_image_of_mem _ hp), Or.inr rfl⟩

end TopologyByExample.TwoHalfLineRemainders
