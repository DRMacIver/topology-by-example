import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the identity compactification `(X, id_X)` of a compact space `X`, used in 3.5.D.compact-space.
-- It is not in the glossary, because it only makes sense for compact `X`. Its existence is the book's remark
-- that `(X, id_X)` is a compactification.
/-- Engelking 3.5.D.compact-space: for a compact space `X`, the pair `(X, id_X)` is a compactification of `X`. -/
def identityCompactification (X : Type u) [TopologicalSpace X] (hX : IsCompactSpace X) : Compactification X :=
  letI : T2Space X := hX.1
  letI : CompactSpace X := hX.2
  { Y := X
    c := id
    isEmbedding := IsEmbedding.id
    dense := denseRange_id }

/-- Engelking 3.5.D.compact-space: if `X` is compact and `cX` is a compactification of `X`, then the embedding
`c` is onto, so its image is all of `cX`. -/
theorem compactification_range_c_eq_univ (X : Type u) [TopologicalSpace X] (hX : IsCompactSpace X)
    (K : Compactification X) : Set.range K.c = univ := by
  have : CompactSpace X := hX.2
  -- the image of the compact `X` is compact, hence closed in the Hausdorff `cX`,
  -- and it is dense by the definition of a compactification
  have hclosed : IsClosed (Set.range K.c) :=
    (isCompact_range K.isEmbedding.continuous).isClosed
  have hdense : closure (Set.range K.c) = univ := K.dense.closure_range
  rw [hclosed.closure_eq] at hdense
  exact hdense

/-- Engelking 3.5.D.compact-space: if `X` is compact and `cX` is a compactification of `X`, then the embedding
`c : X → cX` is a homeomorphism onto `cX`, that is, there is a homeomorphism `h : X ≃ₜ cX` with `h x = c x`. -/
theorem compactification_c_isHomeomorph (X : Type u) [TopologicalSpace X] (hX : IsCompactSpace X)
    (K : Compactification X) : ∃ h : X ≃ₜ K.Y, ∀ x : X, h x = K.c x := by
  -- an embedding whose image is everything is a homeomorphism
  have hsurj : Function.Surjective K.c := by
    intro y
    have hy : y ∈ Set.range K.c := by
      rw [compactification_range_c_eq_univ X hX K]
      exact Set.mem_univ y
    exact hy
  exact ⟨K.isEmbedding.toHomeomorphOfSurjective hsurj, fun x => rfl⟩

/-- Engelking 3.5.D.compact-space: any two compactifications of a compact space `X` are equivalent. -/
theorem compactificationEquiv_of_isCompactSpace (X : Type u) [TopologicalSpace X] (hX : IsCompactSpace X)
    (K₁ K₂ : Compactification X) : CompactificationEquiv K₁ K₂ := by
  obtain ⟨h₁, h₁c⟩ := compactification_c_isHomeomorph X hX K₁
  obtain ⟨h₂, h₂c⟩ := compactification_c_isHomeomorph X hX K₂
  -- go from `cX` to `X` through the first homeomorphism, then out to the second `c₂X`
  refine ⟨h₁.symm.trans h₂, fun x => ?_⟩
  have hback : h₁.symm (K₁.c x) = x := by
    rw [← h₁c x]
    exact h₁.symm_apply_apply x
  show h₂ (h₁.symm (K₁.c x)) = K₂.c x
  rw [hback, h₂c x]

/-- Engelking 3.5.D.compact-space: any compactification of a compact space `X` is equivalent to the
identity compactification `(X, id_X)`, which is `X` itself. -/
theorem compactificationEquiv_identityCompactification (X : Type u) [TopologicalSpace X]
    (hX : IsCompactSpace X) (K : Compactification X) :
    CompactificationEquiv K (identityCompactification X hX) :=
  compactificationEquiv_of_isCompactSpace X hX K (identityCompactification X hX)

end Engelking
