import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-- Engelking 7.1.D.ind-subspace-defined. Regularity is hereditary: every subspace `M` of a
regular space `X` is regular. Since `ind` is defined exactly for regular spaces, `ind` is therefore
defined on every subspace of a space on which it is defined. -/
theorem isRegularSpace_subspace_of_isRegularSpace {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) (M : Set X) : IsRegularSpace ↥M := by
  -- Book-regularity is `T₁` plus regularity; both pass to subspaces.
  rw [isRegularSpace_iff] at hX ⊢
  obtain ⟨h1, h2⟩ := hX
  exact ⟨inferInstance, inferInstance⟩

end Engelking
