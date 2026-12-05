import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.2.3. For a family of subspaces `A s ⊆ X s`, the sum of the subspaces `A s` and the
subspace of the sum of the `X s` on the union of the `A s` determine the same topology on that
union. Here the disjointness of the family is built into the tagged type `Σ s, X s`, and the union
`⋃ A s` is the set of tagged points `⟨s, x⟩` with `x ∈ A s`. The statement asserts a homeomorphism
between the two spaces that sends each tagged point to itself, which is the same as equality of the
two topologies on the common underlying set. -/
theorem homeomorph_sigma_subspaces_subspace_sigma {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (A : ∀ s, Set (X s)) :
    ∃ e : Homeomorph (Σ s, ↥(A s)) ↥{p : (Σ s, X s) | p.2 ∈ A p.1},
      ∀ q : Σ s, ↥(A s), (e q : Σ s, X s) = ⟨q.1, q.2.1⟩ := by
  -- The inclusion of the sum of the `A s` into the sum of the `X s` is an embedding, since each
  -- summand inclusion is and the index map is the identity.
  let f : (Σ s, ↥(A s)) → Σ s, X s := Sigma.map id (fun s => Subtype.val)
  have hf : Topology.IsEmbedding f :=
    (isEmbedding_sum_map_iff (X := fun s => ↥(A s)) (Y := X) (fun s => Subtype.val)).2
      (fun s => Topology.IsEmbedding.subtypeVal)
  -- Its image is exactly the union of the `A s`, described as the tagged points.
  have hrange : Set.range f = {p : (Σ s, X s) | p.2 ∈ A p.1} := by
    ext p
    constructor
    · rintro ⟨⟨s, a⟩, rfl⟩
      exact a.2
    · intro hp
      exact ⟨⟨p.1, ⟨p.2, hp⟩⟩, rfl⟩
  refine ⟨(hf.toHomeomorph.trans (Homeomorph.setCongr hrange)), fun q => rfl⟩

end Engelking
