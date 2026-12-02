/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinGenericRecursion
public import TopologyByExample.Theorems.LuzinRealSubsets

/-!
# The generic Luzin subset of the real line

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample
namespace LuzinGeneric

/-- The real construction starts with a fixed countable dense seed. -/
def realSeed : Set ℝ := range (fun q : ℚ ↦ (q : ℝ))

/-- The seed is countable. -/
theorem realSeed_countable : realSeed.Countable := countable_range _

/-- The seed is dense. -/
theorem realSeed_dense : Dense realSeed := Rat.denseRange_cast

/-- The real subset obtained from the persistent-cover recursion under CH. -/
def constructedRealSet (hCH : continuum.{0} = aleph 1) : Set ℝ :=
  let F := (LuzinCH.exists_enumeration (X := ℝ) hCH).choose
  let V := (exists_openSequences_enumeration (Y := ℝ) hCH).choose
  realSeed ∪ range (fun a ↦ (stages realSeed realSeed_countable realSeed_dense F V a).point)

/-- The directly constructed real subset is Luzin. -/
theorem constructedRealSet_isLuzin (hCH : continuum.{0} = aleph 1) :
    IsLuzinSet (constructedRealSet hCH) :=
  stages_isLuzinSet realSeed realSeed_countable realSeed_dense _
    (LuzinCH.exists_enumeration hCH).choose_spec _

/-- Every sequence of countable open omega-covers admits a diagonal omega-cover selection. -/
theorem constructedRealSet_selection (hCH : continuum.{0} = aleph 1)
    (W : OpenSequences ℝ)
    (hW : ∀ n, OmegaCovers (fun k ↦ (W n k : Set ℝ)) (constructedRealSet hCH)) :
    ∃ k : ℕ → ℕ, OmegaCovers (fun n ↦ (W n (k n) : Set ℝ)) (constructedRealSet hCH) :=
  stages_selection realSeed realSeed_countable realSeed_dense _ _
    (exists_openSequences_enumeration hCH).choose_spec W hW

end LuzinGeneric

/-- The generic Luzin set, defined by its CH construction. -/
def genericLuzinSet : Set ℝ := by
  classical
  exact if h : continuum.{0} = aleph 1 then LuzinGeneric.constructedRealSet h else ∅

/-- The generic Luzin subspace of the real line. -/
abbrev GenericLuzinSpace := genericLuzinSet

namespace GenericLuzinSpace

/-- The chosen subset is Luzin under CH. -/
theorem isLuzinSet (hCH : continuum.{0} = aleph 1) : IsLuzinSet genericLuzinSet := by
  simp only [genericLuzinSet, dite_eq_left hCH]
  exact LuzinGeneric.constructedRealSet_isLuzin hCH

/-- The generic Luzin space is uncountable under CH. -/
theorem not_countable (hCH : continuum.{0} = aleph 1) : ¬Countable GenericLuzinSpace :=
  (isLuzinSet hCH).not_countable_type

/-- The generic Luzin space has at least two points under CH. -/
theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial GenericLuzinSpace := by
  by_contra h
  let : Subsingleton GenericLuzinSpace := not_nontrivial_iff_subsingleton.mp h
  exact not_countable hCH inferInstance

/-- The generic Luzin space is nonempty under CH. -/
theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty GenericLuzinSpace := by
  let := nontrivial hCH
  infer_instance

/-- The inherited topology is metrizable. -/
theorem metrizableSpace : MetrizableSpace GenericLuzinSpace := inferInstance

/-- The inherited topology has a countable basis. -/
theorem secondCountableTopology : SecondCountableTopology GenericLuzinSpace := inferInstance

/-- Intervals with endpoints outside the Luzin set give a clopen basis. -/
theorem zeroDimensionalSpace (hCH : continuum.{0} = aleph 1) :
    ZeroDimensionalSpace GenericLuzinSpace := LuzinRealSubsets.zeroDimensionalSpace (isLuzinSet hCH)

/-- The generic Luzin space is of second category. -/
theorem secondCategory (hCH : continuum.{0} = aleph 1) :
    ¬IsMeagre (Set.univ : Set GenericLuzinSpace) := (isLuzinSet hCH).not_isMeagre_univ

/-- Every compact subset of the generic Luzin space is countable. -/
theorem compact_countable (hCH : continuum.{0} = aleph 1) {K : Set GenericLuzinSpace}
    (hK : IsCompact K) : K.Countable := LuzinRealSubsets.compact_countable (isLuzinSet hCH) hK

/-- The generic Luzin space is not sigma-compact. -/
theorem not_sigmaCompactSpace (hCH : continuum.{0} = aleph 1) :
    ¬SigmaCompactSpace GenericLuzinSpace := by
  intro h
  obtain ⟨K, hK, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := GenericLuzinSpace)
  have hc := countable_iUnion fun n ↦ compact_countable hCH (hK n)
  rw [hcover] at hc
  exact not_countable hCH (countable_univ_iff.mp hc)

/-- No complete compatible metric exists. -/
theorem not_isCompletelyMetrizableSpace (hCH : continuum.{0} = aleph 1) :
    ¬IsCompletelyMetrizableSpace GenericLuzinSpace := by
  intro h
  obtain ⟨f, _, hf, hfi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (α := GenericLuzinSpace) (by simpa only [countable_univ_iff] using not_countable hCH)
  have hc := compact_countable hCH (isCompact_range hf)
  apply LuzinRealSubsets.not_countable_cantor
  exact countable_of_injective_of_countable_image hfi.injOn
    (by simpa only [image_univ] using hc)

/-- Under CH its cardinality is continuum. -/
theorem cardinalityContinuum (hCH : continuum.{0} = aleph 1) :
    CardinalityContinuum GenericLuzinSpace := (isLuzinSet hCH).cardinalityContinuum_of_ch hCH

/-- The chosen subset retains the diagonal open-cover selection property. -/
theorem selection (hCH : continuum.{0} = aleph 1) (W : LuzinGeneric.OpenSequences ℝ)
    (hW : ∀ n, LuzinGeneric.OmegaCovers (fun k ↦ (W n k : Set ℝ)) genericLuzinSet) :
    ∃ k : ℕ → ℕ, LuzinGeneric.OmegaCovers (fun n ↦ (W n (k n) : Set ℝ)) genericLuzinSet := by
  simp only [genericLuzinSet, dite_eq_left hCH] at hW ⊢
  exact LuzinGeneric.constructedRealSet_selection hCH W hW

end GenericLuzinSpace
end TopologyByExample
