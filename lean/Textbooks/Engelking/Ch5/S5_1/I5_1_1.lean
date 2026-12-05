import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.1. A compact space (in the book's sense, which includes the Hausdorff condition) is
paracompact. -/
theorem isParacompact_of_isCompactSpace {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X) :
    IsParacompact X := by
  -- The book's compact space is Hausdorff and quasi-compact, so it is Mathlib's `T2Space` together with
  -- `CompactSpace`. Mathlib shows that a compact space is paracompact, and the glossary bridge adds the
  -- Hausdorff clause.
  obtain ⟨h2, hc⟩ := Engelking.isCompactSpace_iff.1 hX
  exact Engelking.isParacompact_iff.2 ⟨h2, inferInstance⟩

end Engelking
