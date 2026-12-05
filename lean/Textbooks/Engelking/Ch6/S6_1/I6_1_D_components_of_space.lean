import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.D.components-of-space. The components of two points of a space either coincide or are
disjoint. -/
theorem components_eq_or_disjoint {X : Type u} [TopologicalSpace X] (x y : X) :
    connectedComponent x = connectedComponent y ∨
      Disjoint (connectedComponent x) (connectedComponent y) := by
  -- If the two components differ, they are disjoint; otherwise they coincide.
  by_cases h : connectedComponent x = connectedComponent y
  · exact Or.inl h
  · exact Or.inr (connectedComponent_disjoint h)

/-- Engelking 6.1.D.components-of-space. Each component of a space is a connected subset. -/
theorem isPreconnected_components_of_space {X : Type u} [TopologicalSpace X] (x : X) :
    IsPreconnected (connectedComponent x) :=
  isPreconnected_connectedComponent

/-- Engelking 6.1.D.components-of-space. Each component of a space is a closed subset. -/
theorem isClosed_components_of_space {X : Type u} [TopologicalSpace X] (x : X) :
    IsClosed (connectedComponent x) :=
  isClosed_connectedComponent

/-- Engelking 6.1.D.components-of-space. Two distinct components of a space are disjoint. -/
theorem components_pairwise_disjoint {X : Type u} [TopologicalSpace X] :
    ∀ C₁ ∈ Set.range (connectedComponent (α := X)), ∀ C₂ ∈ Set.range (connectedComponent (α := X)),
      C₁ ≠ C₂ → Disjoint C₁ C₂ := by
  rintro _ ⟨_, rfl⟩ _ ⟨_, rfl⟩ hne
  exact connectedComponent_disjoint hne

/-- Engelking 6.1.D.components-of-space. The components of a space cover the whole space, so together they
form a decomposition of the space. -/
theorem iUnion_connectedComponent_eq_univ {X : Type u} [TopologicalSpace X] :
    (⋃ x : X, connectedComponent x) = Set.univ :=
  Set.eq_univ_of_forall fun x => Set.mem_iUnion.2 ⟨x, mem_connectedComponent⟩

end Engelking
