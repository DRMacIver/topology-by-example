import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- A member of a finite open cover by pairwise disjoint sets is closed: its complement is the union of the others. -/
private lemma isClosed_of_disjoint_open_cover {X : Type u} [TopologicalSpace X] {m : ℕ} (V : Fin m → Set X)
    (hV : IsOpenCover V) (hdisj : ∀ i j : Fin m, i ≠ j → V i ∩ V j = ∅) (i : Fin m) :
    IsClosed (V i) := by
  have hcompl : (V i)ᶜ = ⋃ j ∈ {j : Fin m | j ≠ i}, V j := by
    ext x
    simp only [mem_compl_iff, mem_iUnion, mem_ofPred_eq, exists_prop]
    constructor
    · intro hx
      have hcov : x ∈ ⋃ j, V j := by rw [hV.1]; exact mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 hcov
      refine ⟨j, ?_, hj⟩
      rintro rfl
      exact hx hj
    · rintro ⟨j, hji, hxj⟩ hxi
      have hx : x ∈ V i ∩ V j := ⟨hxi, hxj⟩
      rw [hdisj i j hji.symm] at hx
      exact hx
  rw [← isOpen_compl_iff, hcompl]
  exact isOpen_biUnion fun j _ => hV.2 j

/-- Engelking 6.2.D.refinement-functionally-open. Let `X` be strongly zero-dimensional and let `U` be a finite
functionally open cover of `X`. Every refinement `V` of `U` that the definition of strong zero-dimensionality
supplies for `U` (a finite open cover refining `U` whose distinct members are disjoint) consists of clopen sets. -/
theorem isClopen_refinement_of_isStronglyZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsStronglyZeroDimensional X) {k m : ℕ} (U : Fin k → Set X) (hU : IsFunctionallyOpenCover U)
    (V : Fin m → Set X) (hV : IsOpenCover V) (hVU : IsRefinement V U)
    (hdisj : ∀ i j : Fin m, i ≠ j → V i ∩ V j = ∅) :
    ∀ i : Fin m, IsClopen (V i) := by
  have _ := hX
  have _ := hU
  have _ := hVU
  intro i
  exact ⟨isClosed_of_disjoint_open_cover V hV hdisj i, hV.2 i⟩

/-- Engelking 6.2.D.refinement-functionally-open. Let `X` be strongly zero-dimensional and let `U` be a finite
functionally open cover of `X`. Every refinement `V` of `U` that the definition of strong zero-dimensionality
supplies for `U` is a functionally open cover of `X`. -/
theorem isFunctionallyOpenCover_refinement_of_isStronglyZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsStronglyZeroDimensional X) {k m : ℕ} (U : Fin k → Set X) (hU : IsFunctionallyOpenCover U)
    (V : Fin m → Set X) (hV : IsOpenCover V) (hVU : IsRefinement V U)
    (hdisj : ∀ i j : Fin m, i ≠ j → V i ∩ V j = ∅) :
    IsFunctionallyOpenCover V := by
  have _ := hX
  have _ := hU
  have _ := hVU
  refine ⟨hV.1, fun i => ?_⟩
  -- Each member is clopen, so its indicator function is continuous and vanishes exactly off the member.
  have hcl : IsClopen (V i) := ⟨isClosed_of_disjoint_open_cover V hV hdisj i, hV.2 i⟩
  rw [isFunctionallyOpen_iff_exists_real]
  refine ⟨(V i).indicator (fun _ => (1 : ℝ)), ?_, ?_⟩
  · exact Continuous.indicator (by rw [hcl.frontier_eq]; simp) continuous_const
  · ext x
    by_cases hx : x ∈ V i <;> simp [hx, indicator]

end Engelking
