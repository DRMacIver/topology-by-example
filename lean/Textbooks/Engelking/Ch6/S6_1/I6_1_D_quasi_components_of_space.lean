import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- If `y` lies in the quasi-component of `x`, then `x` lies in the quasi-component of `y`: a clopen set
containing `y` but not `x` would have a clopen complement containing `x` but not `y`. -/
private theorem mem_quasiComponent_symm {X : Type u} [TopologicalSpace X] {x y : X}
    (h : y ∈ quasiComponent x) : x ∈ quasiComponent y := by
  rw [mem_quasiComponent] at h ⊢
  intro F hF hyF
  by_contra hxF
  have h' := h Fᶜ hF.compl (Set.mem_compl hxF)
  exact (Set.mem_compl_iff F y).1 h' hyF

/-- If `y` lies in the quasi-component of `x`, then the quasi-component of `y` is contained in that of
`x`. -/
private theorem quasiComponent_subset_of_mem {X : Type u} [TopologicalSpace X] {x y : X}
    (h : y ∈ quasiComponent x) : quasiComponent y ⊆ quasiComponent x := by
  intro w hw
  rw [mem_quasiComponent] at h hw ⊢
  intro F hF hxF
  exact hw F hF (h F hF hxF)

/-- Engelking 6.1.D.quasi-components-of-space. Two quasi-components of a space are either equal or
disjoint. -/
theorem quasiComponent_eq_or_disjoint {X : Type u} [TopologicalSpace X] (x y : X) :
    quasiComponent x = quasiComponent y ∨ Disjoint (quasiComponent x) (quasiComponent y) := by
  by_cases h : ∃ z, z ∈ quasiComponent x ∧ z ∈ quasiComponent y
  · obtain ⟨z, hzx, hzy⟩ := h
    left
    apply Set.Subset.antisymm
    · exact (quasiComponent_subset_of_mem (mem_quasiComponent_symm hzx)).trans
        (quasiComponent_subset_of_mem hzy)
    · exact (quasiComponent_subset_of_mem (mem_quasiComponent_symm hzy)).trans
        (quasiComponent_subset_of_mem hzx)
  · right
    exact Set.disjoint_left.2 fun z hzx hzy => h ⟨z, hzx, hzy⟩

/-- Engelking 6.1.D.quasi-components-of-space. The quasi-components of a space cover it: every point
lies in its own quasi-component, so the quasi-components of the space decompose it. -/
theorem iUnion_quasiComponent_eq_univ {X : Type u} [TopologicalSpace X] :
    ⋃ x : X, quasiComponent x = univ :=
  Set.eq_univ_of_forall fun x => Set.mem_iUnion.2 ⟨x, mem_quasiComponent_self x⟩

/-- Engelking 6.1.D.quasi-components-of-space. Every quasi-component of a space is a closed subset of
the space, so the quasi-components of the space are pairwise disjoint closed sets. -/
theorem quasiComponents_isClosed {X : Type u} [TopologicalSpace X] :
    ∀ C ∈ Set.range (quasiComponent : X → Set X), IsClosed C := by
  rintro C ⟨x, rfl⟩
  exact isClosed_quasiComponent x

end Engelking
