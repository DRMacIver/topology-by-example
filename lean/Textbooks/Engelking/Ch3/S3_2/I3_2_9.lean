import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_2.I3_2_8
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.2.9. A real-valued function that is continuous on a compact space is bounded. -/
theorem isBoundedFunction_of_isCompactSpace
    {X : Type u} [TopologicalSpace X] (hX : Engelking.IsCompactSpace X)
    (f : X → ℝ) (hf : Continuous f) :
    Engelking.IsBoundedFunction f := by
  -- The image of a compact space under a continuous map is compact, hence bounded in `ℝ`.
  have : CompactSpace X := (isCompactSpace_iff.1 hX).2
  unfold IsBoundedFunction
  exact isBoundedReal_iff.2 (isCompact_range hf).isBounded

/-- Engelking 3.2.9. A real-valued continuous function on a (nonempty) compact space attains its
supremum: some point of the space is mapped to the least upper bound of the values. -/
theorem exists_eq_sSup_range_of_isCompactSpace
    {X : Type u} [TopologicalSpace X] [Nonempty X] (hX : Engelking.IsCompactSpace X)
    (f : X → ℝ) (hf : Continuous f) :
    ∃ x : X, f x = sSup (range f) := by
  -- The range is a nonempty compact subset of `ℝ`, so its supremum belongs to it.
  have : CompactSpace X := (isCompactSpace_iff.1 hX).2
  obtain ⟨x, hx⟩ := (isCompact_range hf).sSup_mem (range_nonempty f)
  exact ⟨x, hx⟩

/-- Engelking 3.2.9. A real-valued continuous function on a (nonempty) compact space attains its
infimum: some point of the space is mapped to the greatest lower bound of the values. -/
theorem exists_eq_sInf_range_of_isCompactSpace
    {X : Type u} [TopologicalSpace X] [Nonempty X] (hX : Engelking.IsCompactSpace X)
    (f : X → ℝ) (hf : Continuous f) :
    ∃ x : X, f x = sInf (range f) := by
  -- The range is a nonempty compact subset of `ℝ`, so its infimum belongs to it.
  have : CompactSpace X := (isCompactSpace_iff.1 hX).2
  obtain ⟨x, hx⟩ := (isCompact_range hf).sInf_mem (range_nonempty f)
  exact ⟨x, hx⟩

end Engelking
