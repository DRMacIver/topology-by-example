import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.D.countable-refinement-compact. For a regular space `X`, being a Lindelöf space is
equivalent to every open cover of `X` having a countable open refinement. -/
theorem isLindelofSpace_iff_countable_refinement_of_isRegularSpace {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) :
    IsLindelofSpace X ↔
      ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
        ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ (∀ V ∈ 𝒱, ∃ U ∈ 𝒰, V ⊆ U) ∧ 𝒱.Countable := by
  -- The bridge lemma gives the characterisation with regularity as a separate conjunct.
  rw [isLindelofSpace_iff_countable_refinement]
  exact ⟨fun h => h.2, fun h => ⟨hX, h⟩⟩

/-- Engelking 3.8.D.countable-refinement-compact. Every compact space is a Lindelöf space. -/
theorem isLindelofSpace_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) :
    IsLindelofSpace X := by
  -- Engelking's compact space is Hausdorff and quasi-compact; regularity and the
  -- countable-subcover property both follow from it via the Mathlib bridge.
  obtain ⟨h2, hc⟩ := isCompactSpace_iff.1 hX
  rw [isLindelofSpace_iff_mathlib]
  exact ⟨inferInstance, inferInstance⟩

end Engelking
