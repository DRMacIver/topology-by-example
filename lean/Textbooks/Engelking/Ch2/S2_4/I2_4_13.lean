import Engelking.Glossary.Ch2
open Set Topology
namespace Engelking

universe u

private theorem decomp_union_singletons_decomposition {X : Type u} [TopologicalSpace X]
    {M : Set X} {𝓔 : Set (Set M)} (hd : IsDecomposition 𝓔) :
    IsDecomposition
      {A : Set X | (∃ E ∈ 𝓔, A = Subtype.val '' E) ∨ ∃ x : X, x ∉ M ∧ A = {x}} := by
  obtain ⟨hne, hdis, hcov⟩ := hd
  refine ⟨?_, ?_, ?_⟩
  · rintro A (⟨E, hE, rfl⟩ | ⟨x, -, rfl⟩)
    · exact (hne E hE).image _
    · exact singleton_nonempty x
  · intro A hA B hB hAB
    show Disjoint A B
    rcases hA with ⟨E, hE, rfl⟩ | ⟨x, hx, rfl⟩ <;> rcases hB with ⟨F, hF, rfl⟩ | ⟨y, hy, rfl⟩
    · have hEF : E ≠ F := by rintro rfl; exact hAB rfl
      exact (disjoint_image_iff Subtype.val_injective).2 (hdis hE hF hEF)
    · rw [Set.disjoint_singleton_right]
      rintro ⟨m, -, rfl⟩
      exact hy m.2
    · rw [Set.disjoint_singleton_left]
      rintro ⟨m, -, rfl⟩
      exact hx m.2
    · have hxy : x ≠ y := by rintro rfl; exact hAB rfl
      exact Set.disjoint_singleton.2 hxy
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ M
    · have hxU : (⟨x, hx⟩ : M) ∈ ⋃₀ 𝓔 := hcov ▸ mem_univ _
      obtain ⟨E, hE, hxE⟩ := hxU
      exact ⟨Subtype.val '' E, Or.inl ⟨E, hE, rfl⟩, ⟨⟨x, hx⟩, hxE, rfl⟩⟩
    · exact ⟨{x}, Or.inr ⟨x, hx, rfl⟩, mem_singleton x⟩

/-- Helper: every point of `X` lies in some member of the enlarged decomposition. -/
private theorem decomp_union_singletons_cover {X : Type u} [TopologicalSpace X]
    {M : Set X} {𝓔 : Set (Set M)} (hd : IsDecomposition 𝓔) (x : X) :
    ∃ F ∈ {A : Set X | (∃ E ∈ 𝓔, A = Subtype.val '' E) ∨ ∃ x : X, x ∉ M ∧ A = {x}},
      x ∈ F := by
  have hdec := decomp_union_singletons_decomposition (M := M) hd
  have : x ∈ ⋃₀ {A : Set X | (∃ E ∈ 𝓔, A = Subtype.val '' E) ∨ ∃ x : X, x ∉ M ∧ A = {x}} :=
    hdec.2.2 ▸ mem_univ x
  obtain ⟨F, hF, hxF⟩ := this
  exact ⟨F, hF, hxF⟩

/-- Engelking 2.4.13. Let `M` be a closed subspace of `X`, and let `𝓔` be an upper semicontinuous
decomposition of `M`, with `M` carrying its subspace topology. Viewing the members of `𝓔` as subsets
of `X`, and adding the one-point sets `{x}` for `x ∉ M`, gives an upper semicontinuous decomposition
of `X`. -/
theorem isUpperSemicontinuousDecomposition_union_singletons {X : Type u} [TopologicalSpace X]
    {M : Set X} (hM : IsClosed M) {𝓔 : Set (Set M)}
    (h𝓔 : IsUpperSemicontinuousDecomposition 𝓔) :
    IsUpperSemicontinuousDecomposition
      {A : Set X | (∃ E ∈ 𝓔, A = Subtype.val '' E) ∨ ∃ x : X, x ∉ M ∧ A = {x}} := by
  obtain ⟨hd, hcl⟩ := h𝓔
  refine ⟨decomp_union_singletons_decomposition hd, ?_⟩
  apply isClosedEquivalence_iff_union.2
  intro A hA
  -- The union of members of the new decomposition meeting `A` is `val '' S ∪ A`,
  -- where `S` is the union of members of `𝓔` meeting `A ∩ M`.
  have hB : IsClosed (Subtype.val ⁻¹' A : Set M) := hA.preimage continuous_subtype_val
  have hS : IsClosed {m : M | ∃ a ∈ (Subtype.val ⁻¹' A : Set M), ∃ E ∈ 𝓔, a ∈ E ∧ m ∈ E} :=
    isClosedEquivalence_iff_union.1 hcl _ hB
  have hSX : IsClosed (Subtype.val '' {m : M | ∃ a ∈ (Subtype.val ⁻¹' A : Set M),
      ∃ E ∈ 𝓔, a ∈ E ∧ m ∈ E}) := hM.isClosedMap_subtype_val _ hS
  have hset : {x : X | ∃ a ∈ A, ∃ F ∈ {A : Set X | (∃ E ∈ 𝓔, A = Subtype.val '' E) ∨
      ∃ x : X, x ∉ M ∧ A = {x}}, a ∈ F ∧ x ∈ F} =
      Subtype.val '' {m : M | ∃ a ∈ (Subtype.val ⁻¹' A : Set M), ∃ E ∈ 𝓔, a ∈ E ∧ m ∈ E} ∪ A := by
    ext x
    constructor
    · rintro ⟨a, haA, F, hF, haF, hxF⟩
      rcases hF with ⟨E, hE, rfl⟩ | ⟨y, hy, rfl⟩
      · obtain ⟨a', ha'E, rfl⟩ := haF
        obtain ⟨m, hmE, rfl⟩ := hxF
        exact Or.inl ⟨m, ⟨a', by exact haA, E, hE, ha'E, hmE⟩, rfl⟩
      · rw [mem_singleton_iff] at haF hxF
        subst haF
        subst hxF
        exact Or.inr haA
    · rintro (⟨m, ⟨a', ha'A, E, hE, ha'E, hmE⟩, rfl⟩ | hxA)
      · refine ⟨↑a', ha'A, Subtype.val '' E, Or.inl ⟨E, hE, rfl⟩, ⟨a', ha'E, rfl⟩,
          ⟨m, hmE, rfl⟩⟩
      · obtain ⟨F, hF, hxF⟩ := decomp_union_singletons_cover hd x
        exact ⟨x, hxA, F, hF, hxF, hxF⟩
  have hfin : IsClosed (Subtype.val '' {m : M | ∃ a ∈ (Subtype.val ⁻¹' A : Set M),
      ∃ E ∈ 𝓔, a ∈ E ∧ m ∈ E} ∪ A) := hSX.union hA
  exact hset ▸ hfin

end Engelking
