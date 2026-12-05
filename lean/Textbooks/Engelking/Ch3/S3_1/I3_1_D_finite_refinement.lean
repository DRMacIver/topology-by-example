import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.1.D.finite-refinement. For a Hausdorff space `X`, `X` is compact if and only if
every open cover of `X` has a finite open refinement. The cover is indexed by a type `S` in
universe `u`, and the finite refinement is indexed by `Fin n`. -/
theorem isCompactSpace_iff_forall_exists_finite_open_refinement
    (X : Type u) [TopologicalSpace X] [T2Space X] :
    IsCompactSpace X ↔ ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (n : ℕ) (B : Fin n → Set X), IsOpenCover B ∧ IsRefinement B A := by
  constructor
  · -- Compact: take a finite subcover and index it by `Fin` via the card of the finset.
    intro hX S A hA
    obtain ⟨T, hT⟩ := (Engelking.compactSpace_iff_finite_subcover.1
      (Engelking.isCompactSpace_iff.1 hX).2) A (fun s => hA.2 s) hA.1
    refine ⟨T.card, fun i => A (T.equivFin.symm i).1, ⟨?_, fun i => hA.2 _⟩,
      fun i => ⟨(T.equivFin.symm i).1, subset_rfl⟩⟩
    apply eq_univ_of_univ_subset
    intro x _
    have hx : x ∈ ⋃ s ∈ T, A s := by
      rw [hT]
      exact mem_univ x
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
    refine mem_iUnion.2 ⟨T.equivFin ⟨s, hs⟩, ?_⟩
    simpa using hxs
  · -- Finitely refinable: from a finite refinement, extract a finite subcover of the original cover.
    intro h
    refine Engelking.isCompactSpace_iff.2 ⟨inferInstance, Engelking.compactSpace_iff_finite_subcover.2 ?_⟩
    intro S U hU hcov
    classical
    obtain ⟨n, B, hBc, href⟩ := h S U ⟨hcov, hU⟩
    have href' : ∀ i, ∃ s, B i ⊆ U s := href
    choose σ hσ using href'
    refine ⟨Finset.univ.image σ, ?_⟩
    apply eq_univ_of_univ_subset
    intro x _
    have hx : x ∈ ⋃ i, B i := by
      rw [hBc.1]
      exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    exact mem_iUnion₂.2 ⟨σ i, Finset.mem_image_of_mem σ (Finset.mem_univ i), hσ i hi⟩

end Engelking
