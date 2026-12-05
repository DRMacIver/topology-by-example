import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.D.zd-tychonoff. Every zero-dimensional space is a Tychonoff space. -/
theorem isTychonoff_of_isZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsZeroDimensional X) : IsTychonoff X := by
  -- A zero-dimensional space is `T₁` by definition, and it is completely regular,
  -- because a base of clopen sets gives the required functions to `I`.
  obtain ⟨_, ht1, hZ⟩ := isZeroDimensional_iff.1 hX
  rw [isTychonoff_iff]
  exact ⟨ht1, inferInstance⟩

end Engelking
