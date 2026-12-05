import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_10
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.13. If every two points of a space `X` lie in a common connected subspace of `X`,
then `X` is connected. -/
theorem preconnectedSpace_of_forall_exists_isPreconnected {X : Type u} [TopologicalSpace X]
    (h : ∀ x y : X, ∃ C : Set X, IsPreconnected C ∧ x ∈ C ∧ y ∈ C) :
    PreconnectedSpace X := by
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x₀⟩⟩
  · rw [preconnectedSpace_iff_univ, Set.univ_eq_empty_iff.mpr hX]
    exact isPreconnected_empty
  -- Fix a base point `x₀`; for each `x` pick a connected set `C x` containing `x₀` and `x`.
  choose C hC h0 hx using fun x => h x₀ x
  -- Every `C x` contains `x₀`, so the family has a common point.
  have hI : (⋂ x : X, C x).Nonempty := ⟨x₀, Set.mem_iInter.mpr h0⟩
  -- The union of the family covers `X`, since each `x` lies in `C x`.
  have hU : (⋃ x : X, C x) = univ :=
    Set.eq_univ_of_forall fun y => Set.mem_iUnion.mpr ⟨y, hx y⟩
  rw [preconnectedSpace_iff_univ, ← hU]
  exact isPreconnected_iUnion_of_nonempty_iInter C hC hI

end Engelking
