import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.3. For an arbitrary set `X`, declaring `A` close to `B` exactly when `A ∩ B` is nonempty
gives a proximity on `X`: the relation satisfies (P1)–(P5). -/
theorem isProximity_inter_nonempty (X : Type u) :
    IsProximity (fun A B : Set X => (A ∩ B).Nonempty) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- (P1) symmetry of intersection
    intro A B h
    rwa [Set.inter_comm]
  · -- (P2) distributivity of intersection over union
    intro A B C
    rw [Set.inter_union_distrib_left, Set.union_nonempty]
  · -- (P3) two singletons meet exactly when they are equal
    intro x y
    rw [Set.singleton_inter_nonempty, Set.mem_singleton_iff]
  · -- (P4) the empty set meets nothing
    simp
  · -- (P5) the complements of `A` and `B` witness the splitting
    intro A B h
    refine ⟨Aᶜ, Bᶜ, ?_, ?_, ?_⟩
    · rw [Set.not_nonempty_iff_eq_empty, Set.inter_compl_self]
    · rw [Set.not_nonempty_iff_eq_empty, Set.inter_compl_self]
    · rw [Set.not_nonempty_iff_eq_empty] at h
      rw [← Set.compl_inter, h, Set.compl_empty]

/-- Engelking 8.4.3. The topology induced by the proximity "close means intersecting" on an arbitrary set `X`
is the discrete topology on `X`. This is the discrete proximity space. -/
theorem discreteTopology_proxTopology_inter (X : Type u) :
    @DiscreteTopology X (proxTopology (isProximity_inter_nonempty X)) := by
  -- The closure of `A` is `A` itself, so every set is closed and hence open.
  have hcl : ∀ A : Set X, proxClosure (fun A B : Set X => (A ∩ B).Nonempty) A = A := by
    intro A
    ext x
    show ({x} ∩ A).Nonempty ↔ x ∈ A
    rw [Set.singleton_inter_nonempty]
  rw [@discreteTopology_iff_forall_isOpen X (proxTopology (isProximity_inter_nonempty X))]
  intro G
  show proxClosure (fun A B : Set X => (A ∩ B).Nonempty) Gᶜ = Gᶜ
  exact hcl _

end Engelking
