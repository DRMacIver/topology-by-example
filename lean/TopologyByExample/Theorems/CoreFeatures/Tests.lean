/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreFeatures.Rigidity
public import TopologyByExample.Theorems.SectionCompactTests
public import TopologyByExample.Theorems.CompactDispersionRemainder
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Compact traces and countable-dimensional pieces of a labelled space

The ground space controls compact coherence, since a two-point compact
trace detects each relation within one chain. Countably many additional
points preserve both countable dimension and σ-compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreFeatures

namespace Labelled

variable {X : Type*} [TopologicalSpace X] {r : X → ℕ}

/-- Finite labels preserve and reflect compact coherence. -/
theorem compactlyCoherent_iff (r : X → ℕ) :
    CompactlyCoherentSpace (Labelled r) ↔ CompactlyCoherentSpace X := by
  constructor
  · exact fun _ ↦ compactlyCoherentSpace_of_retract (continuous_base r) (continuous_root r)
      (inverse r)
  intro h
  refine CompactlyCoherentSpace.of_isOpen fun U hu ↦ open_iff.mpr ⟨?_, ?_⟩
  · refine CompactlyCoherentSpace.isOpen_iff.mpr fun K hk ↦ ?_
    let f : K → base r '' K := fun x ↦ ⟨base r x.val, mem_image_of_mem _ x.property⟩
    have hf : Continuous f :=
      ((continuous_base r).comp continuous_subtypeVal).subtype_mk _
    exact (hu _ (hk.image (continuous_base r))).preimage hf
  · intro p hp q he hl
    let K : Set (Labelled r) := {p, q}
    have hk : IsCompact K := (finite_singleton q).insert p |>.isCompact
    obtain ⟨V, hv, hvu⟩ := isOpen_induced_iff.mp (hu K hk)
    have hmem (z : Labelled r) (hz : z ∈ K) : z ∈ V ↔ z ∈ U :=
      Set.ext_iff.mp hvu ⟨z, hz⟩
    exact (hmem q (by simp [K])).mp ((open_iff.mp hv).2 p
      ((hmem p (by simp [K])).mpr hp) q he hl)

private def parts (r : X → ℕ) : Option (tags r) → Set (Labelled r)
  | none => range (base r)
  | some p => {p.val}

omit [TopologicalSpace X] in
private theorem cover (r : X → ℕ) : ⋃ i, parts r i = univ := by
  apply eq_univ_of_forall
  intro p
  rcases Nat.eq_zero_or_pos p.level with hp | hp
  · exact mem_iUnion.mpr ⟨none, p.root, Labelled.ext rfl hp.symm⟩
  · exact mem_iUnion.mpr ⟨some ⟨p, hp⟩, rfl⟩

/-- Distinct labelling preserves σ-compactness. -/
theorem sigmaCompact (h : Distinct r) [SigmaCompactSpace X] : SigmaCompactSpace (Labelled r) := by
  have : Countable (tags r) := countable_tags h
  rw [← isSigmaCompact_univ_iff, ← cover r]
  apply isSigmaCompact_iUnion
  rintro (_ | p)
  · exact isSigmaCompact_range (continuous_base r)
  · exact isCompact_singleton.isSigmaCompact

/-- Countable dimension passes in both directions under distinct labelling. -/
theorem countableDimensional_iff (h : Distinct r) :
    CountableDimensionalSpace (Labelled r) ↔ CountableDimensionalSpace X := by
  refine ⟨fun _ ↦ PolishSpaces.countableDimensionalSpace_of_isEmbedding
    (closed_base r).isEmbedding, ?_⟩
  intro hd
  have : Countable (tags r) := countable_tags h
  apply PolishSpaces.countableDimensional_of_countable_cover (parts r) (cover r)
  rintro (_ | p)
  · exact Homeomorph.countableDimensionalSpace_of_homeomorph
      (closed_base r).isEmbedding.toHomeomorph
  · exact PolishSpaces.countableDimensional_of_subsingleton (X := ↥({p.val} : Set (Labelled r)))

end Labelled

end TopologyByExample.CoreFeatures
