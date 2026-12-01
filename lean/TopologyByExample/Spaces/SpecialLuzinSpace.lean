/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinIntegerPower
public import TopologyByExample.Operators.Product
public import Mathlib.Topology.MetricSpace.Perfect

/-!
# The special Luzin space under CH

The chosen subset of integer sequences has full sumset. Its construction and
uncountability require CH; the carrier is empty if CH fails.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Cardinal TopologicalSpace
namespace TopologyByExample

/-- The special Luzin subset supplied by the CH construction. -/
def specialLuzinSet : Set (ℕ → ℤ) :=
  if h : continuum.{0} = aleph 1 then LuzinSpecial.constructedSet h else ∅

/-- The special Luzin subspace of integer sequences. -/
abbrev SpecialLuzinSpace := specialLuzinSet

namespace SpecialLuzinSpace

/-- Under CH the chosen set is Luzin. -/
theorem isLuzinSet (hCH : continuum.{0} = aleph 1) : IsLuzinSet specialLuzinSet := by
  simp only [specialLuzinSet, dite_eq_left hCH]
  exact (LuzinSpecial.constructedSet_spec hCH).1

/-- Every integer sequence is the sum of two members of the chosen set. -/
theorem full_sumset (hCH : continuum.{0} = aleph 1) (z : ℕ → ℤ) :
    ∃ x ∈ specialLuzinSet, ∃ y ∈ specialLuzinSet, x + y = z := by
  simp only [specialLuzinSet, dite_eq_left hCH]
  exact (LuzinSpecial.constructedSet_spec hCH).2 z

/-- The special Luzin space is uncountable under CH. -/
theorem not_countable (hCH : continuum.{0} = aleph 1) : ¬Countable SpecialLuzinSpace :=
  (isLuzinSet hCH).not_countable_type

/-- The special Luzin space is nonempty under CH. -/
theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty SpecialLuzinSpace := by
  obtain ⟨x, hx, _, _, _⟩ := full_sumset hCH 0
  exact ⟨⟨x, hx⟩⟩

/-- The special Luzin space has at least two points under CH. -/
theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial SpecialLuzinSpace := by
  by_contra h
  let : Subsingleton SpecialLuzinSpace := not_nontrivial_iff_subsingleton.mp h
  exact not_countable hCH inferInstance

/-- The special Luzin space is of second category. -/
theorem secondCategory (hCH : continuum.{0} = aleph 1) :
    ¬IsMeagre (Set.univ : Set SpecialLuzinSpace) :=
  (isLuzinSet hCH).not_isMeagre_univ

/-- The special Luzin space is not sigma-compact. -/
theorem not_sigmaCompactSpace (hCH : continuum.{0} = aleph 1) :
    ¬SigmaCompactSpace SpecialLuzinSpace :=
  LuzinIntegerPower.not_sigmaCompactSpace (isLuzinSet hCH)

/-- No complete compatible metric exists on the special Luzin space. -/
theorem not_isCompletelyMetrizableSpace (hCH : continuum.{0} = aleph 1) :
    ¬IsCompletelyMetrizableSpace SpecialLuzinSpace := by
  intro h
  obtain ⟨f, _, hf, hfi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (α := SpecialLuzinSpace) (by simpa only [countable_univ_iff] using not_countable hCH)
  have hc := LuzinIntegerPower.compact_countable (isLuzinSet hCH) (isCompact_range hf)
  have hu : (Set.univ : Set (ℕ → Bool)).Countable :=
    countable_of_injective_of_countable_image hfi.injOn
    (by simpa only [image_univ] using hc)
  have hb := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hu)
  have hc : continuum ≤ aleph0 := by simpa [Cardinal.mk_arrow] using hb
  exact Cardinal.aleph0_lt_continuum.not_ge hc

/-- Its cardinality is continuum under CH. -/
theorem cardinalityContinuum (hCH : continuum.{0} = aleph 1) :
    CardinalityContinuum SpecialLuzinSpace :=
  (isLuzinSet hCH).cardinalityContinuum_of_ch hCH

/-- The inherited topology is metrizable. -/
theorem metrizableSpace : MetrizableSpace SpecialLuzinSpace := inferInstance

/-- The inherited topology has a countable basis. -/
theorem secondCountableTopology : SecondCountableTopology SpecialLuzinSpace := inferInstance

/-- Cylinder sets give a clopen basis. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace SpecialLuzinSpace :=
  zeroDimensionalSpace_of_isInducing Topology.IsInducing.subtypeVal

end SpecialLuzinSpace
end TopologyByExample
