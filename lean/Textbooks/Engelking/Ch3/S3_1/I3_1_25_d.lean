import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_2.I1_2_6

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.25.d. In the space of Example 1.2.6 on an infinite set `X`, every open cover has a
finite subcover. The index type of the cover is arbitrary. -/
theorem example126Space_open_cover_finite_subcover {X : Type u} [Infinite X] {ι : Type*}
    (U : ι → Set (Example126Space X)) (hU : ∀ i, IsOpen (U i)) (hcover : ⋃ i, U i = univ) :
    ∃ T : Finset ι, ⋃ i ∈ T, U i = univ := by
  classical
  -- Every point lies in some member of the cover.
  have hcov : ∀ y : Example126Space X, ∃ i, y ∈ U i := fun y => by
    have hy : y ∈ ⋃ i, U i := by rw [hcover]; exact mem_univ y
    exact mem_iUnion.mp hy
  -- Pick one non-empty open set `U i0`; by Example 1.2.6 its complement is finite.
  obtain ⟨x0⟩ := Infinite.nonempty X
  obtain ⟨i0, hi0⟩ := hcov x0
  choose g hg using hcov
  rcases (isOpen_topologyOfFiniteClosedFamily_iff (X := X) (U i0)).mp (hU i0) with h | ⟨F, hF, h⟩
  · exact absurd h (Set.nonempty_of_mem hi0).ne_empty
  · -- The finitely many points outside `U i0` are covered by the images of `g` on `F`.
    refine ⟨insert i0 (hF.toFinset.image g), ?_⟩
    apply eq_univ_of_forall
    intro y
    by_cases hy : y ∈ U i0
    · exact mem_iUnion₂.mpr ⟨i0, Finset.mem_insert_self _ _, hy⟩
    · have hyF : y ∈ F := by
        by_contra hyF'
        apply hy
        rw [h]
        exact hyF'
      exact mem_iUnion₂.mpr
        ⟨g y, Finset.mem_insert_of_mem (Finset.mem_image_of_mem g (hF.mem_toFinset.mpr hyF)),
          hg y⟩

/-- Engelking 3.1.25.d. The space of Example 1.2.6 on an infinite set `X` is not a Hausdorff space. -/
theorem not_t2Space_example126Space {X : Type u} [Infinite X] :
    ¬ T2Space (Example126Space X) := by
  intro h
  -- Two distinct points of `X` cannot be separated: any two non-empty open sets meet.
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  have hxy' : toExample126Space X x ≠ toExample126Space X y := hxy
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy'
  obtain ⟨z, hzU, hzV⟩ :=
    nonempty_inter_of_isOpen_topologyOfFiniteClosedFamily (X := X) hU hV ⟨x, hxU⟩ ⟨y, hyV⟩
  exact (Set.disjoint_left.mp hUV hzU) hzV

/-- Engelking 3.1.25.d. The space of Example 1.2.6 on an infinite set `X` is not compact in the sense of
`Engelking.IsCompactSpace` (Hausdorff and quasi-compact). -/
theorem not_isCompactSpace_example126Space {X : Type u} [Infinite X] :
    ¬ Engelking.IsCompactSpace (Example126Space X) := by
  -- The space is not Hausdorff, which is one of the two requirements.
  intro h
  exact not_t2Space_example126Space h.1

end Engelking
