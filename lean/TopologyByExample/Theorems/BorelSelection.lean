/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelSelectionImages
public import TopologyByExample.Theorems.GammaPairCardinal
import TopologyByExample.Theorems.TinyBundle005
import TopologyByExample.Theorems.TinyBundle006

/-!
# Selection principles under Borel's conjecture

Metrizable Rothberger spaces are countable under Borel's conjecture, so
their products are both Rothberger and Hurewicz. The same hypothesis makes
the δ and γ properties equivalent for Tychonoff spaces by the projective
criterion for γ.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample.SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Under Borel's conjecture the δ property implies γ for Tychonoff spaces. -/
theorem GerlitsNagyDelta.gerlitsNagy_of_borelConjecture [T35Space X]
    (h : GerlitsNagyDelta X) (hc : BorelConjecture) : GerlitsNagy X := by
  apply selectionS1_of_omegaGamma
  apply omegaGamma_of_projective h.omegaLindelof
  intro Z _ _ _ f hf hs
  have := (h.image hf hs).countable hc
  exact omegaGamma_of_selectionS1 (GammaPair.gerlitsNagy_of_countable Z)

/-- Under Borel's conjecture the product of two metrizable Rothberger spaces
has both the Hurewicz and the Rothberger property. -/
theorem BorelConjecture.rothberger_product [MetrizableSpace X] [MetrizableSpace Y]
    (hc : BorelConjecture) (hx : Rothberger X) (hy : Rothberger Y) :
    Hurewicz (X × Y) ∧ Rothberger (X × Y) := by
  have := hx.countable hc
  have := hy.countable hc
  have : SigmaCompactSpace (X × Y) := by
    refine SigmaCompactSpace.of_countable (range (fun x : X × Y ↦ ({x} : Set (X × Y))))
      (countable_range _) (forall_mem_range.mpr fun _ ↦ isCompact_singleton) ?_
    exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, rfl⟩
  exact ⟨hurewicz_of_sigmaCompact, rothberger_of_countable⟩

/-- Under Borel's conjecture every metrizable γ-space has cardinality strictly
below the pseudointersection number. -/
theorem GerlitsNagy.cardinal_lt_pseudoIntersectionNumber {Z : Type} [TopologicalSpace Z]
    [MetrizableSpace Z] (h : GerlitsNagy Z) (hc : BorelConjecture) :
    #Z < CardinalCharacteristics.pseudoIntersectionNumber := by
  have := h.countable hc
  exact mk_le_aleph0.trans_lt
    (aleph_one_le_iff.mp CardinalCharacteristics.aleph_one_le_pseudoIntersectionNumber)

end TopologyByExample.SelectionPrinciples
