import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.7. For every topological space, the density is at most the weight. -/
theorem density_le_weight (X : Type u) [TopologicalSpace X] :
    density X ≤ weight X := by
  -- Take a base `B` with `|B| = w(X)`.
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  -- Pick one point in each non-empty member of `B`; the picked points form `A`.
  let T := {U : B // (U : Set X).Nonempty}
  let f : T → X := fun p => p.2.some
  have hA : Dense (Set.range f) := by
    rw [dense_iff_inter_open]
    intro V hV hVne
    obtain ⟨x, hxV⟩ := hVne
    -- A base member `U` with `x ∈ U ⊆ V` exists.
    obtain ⟨U, hUB, hxU, hUV⟩ :=
      (isBase_iff_isTopologicalBasis.1 hB).exists_subset_of_mem_open hxV hV
    have hUne : (U : Set X).Nonempty := ⟨x, hxU⟩
    let p : T := ⟨⟨U, hUB⟩, hUne⟩
    exact ⟨f p, hUV hUne.some_mem, p, rfl⟩
  -- `|A| ≤ |T| ≤ |B| = w(X)`.
  have hcardA : Cardinal.mk (Set.range f) ≤ Cardinal.mk B :=
    (Cardinal.mk_range_le).trans (Cardinal.mk_subtype_le _)
  exact (density_le_iff (X := X)).2 ⟨Set.range f, hA, hcardA.trans hcard.le⟩

end Engelking
