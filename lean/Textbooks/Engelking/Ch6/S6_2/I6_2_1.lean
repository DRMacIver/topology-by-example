import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.1. A zero-dimensional space is hereditarily disconnected, i.e. it is Mathlib's
`TotallyDisconnectedSpace`: every connected subset has at most one point. -/
theorem totallyDisconnectedSpace_of_isZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsZeroDimensional X) : TotallyDisconnectedSpace X := by
  -- Every connected set is a subsingleton: if `x₁ ≠ x₂` lie in `A`, a clopen set separates them
  -- and splits `A` into two relatively open pieces, contradicting connectedness.
  obtain ⟨_, _, B, hB, hcl⟩ := hX
  rw [hereditarilyDisconnected_iff]
  intro A hA x1 hx1 x2 hx2
  by_contra hne
  have hbase := isBase_iff_isTopologicalBasis.1 hB
  obtain ⟨U, hUB, hx1U, hUsub⟩ :=
    hbase.exists_subset_of_mem_open (mem_compl_singleton_iff.2 hne) isOpen_compl_singleton
  have hUcl : IsClopen U := hcl U hUB
  have hsub : A ⊆ U ∨ A ⊆ Uᶜ :=
    hA.subset_or_subset hUcl.isOpen hUcl.isClosed.isOpen_compl disjoint_compl_right
      (fun x _ => (em (x ∈ U)).elim Or.inl Or.inr)
  rcases hsub with h | h
  · exact hUsub (h hx2) (mem_singleton x2)
  · exact h hx1 hx1U

end Engelking
