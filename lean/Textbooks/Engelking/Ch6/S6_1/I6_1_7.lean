import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.7. A subspace `C` of a topological space is connected if and only if, whenever `C` is
the union of two separated subsets `X₁` and `X₂` of the space, one of them is empty. -/
theorem isPreconnected_iff_of_areSeparated_union {X : Type u} [TopologicalSpace X] (C : Set X) :
    IsPreconnected C ↔
      ∀ X₁ X₂ : Set X, AreSeparated X₁ X₂ → C = X₁ ∪ X₂ → X₁ = ∅ ∨ X₂ = ∅ := by
  constructor
  · -- Connected implies no separation: the complements of the closures of `X₂` and `X₁`
    -- are open sets that split `C`, and the intersection of those two open sets misses `C`.
    intro hC X₁ X₂ hsep hcov
    by_contra hne
    rw [not_or] at hne
    obtain ⟨⟨x1, hx1⟩, ⟨x2, hx2⟩⟩ := hne.imp Set.nonempty_iff_ne_empty.mpr Set.nonempty_iff_ne_empty.mpr
    obtain ⟨d1, d2⟩ := areSeparated_iff_disjoint.mp hsep
    have hU : IsOpen (closure X₂)ᶜ := isClosed_closure.isOpen_compl
    have hV : IsOpen (closure X₁)ᶜ := isClosed_closure.isOpen_compl
    have hsub : C ⊆ (closure X₂)ᶜ ∪ (closure X₁)ᶜ := by
      intro x hx
      rw [hcov] at hx
      rcases hx with hx | hx
      · exact Or.inl (fun h => Set.disjoint_left.mp d1 hx h)
      · exact Or.inr (fun h => Set.disjoint_left.mp d2 h hx)
    have hx1C : x1 ∈ C := by rw [hcov]; exact Or.inl hx1
    have hx2C : x2 ∈ C := by rw [hcov]; exact Or.inr hx2
    obtain ⟨x, hxC, hxU, hxV⟩ :=
      hC _ _ hU hV hsub ⟨x1, hx1C, Set.disjoint_left.mp d1 hx1⟩
        ⟨x2, hx2C, Set.disjoint_right.mp d2 hx2⟩
    rw [hcov] at hxC
    rcases hxC with h | h
    · exact hxV (subset_closure h)
    · exact hxU (subset_closure h)
  · -- Separation implies connectedness: if `C ∩ (U ∩ V)` were empty, the traces `C ∩ U` and
    -- `C ∩ V` would be separated sets covering `C`.
    intro h u v hu hv hsub hx1 hx2
    obtain ⟨x1, hx1C, hx1u⟩ := hx1
    obtain ⟨x2, hx2C, hx2v⟩ := hx2
    by_contra hne
    have hempty : C ∩ (u ∩ v) = ∅ := Set.not_nonempty_iff_eq_empty.mp hne
    have hsep : AreSeparated (C ∩ u) (C ∩ v) := by
      show (C ∩ u) ∩ closure (C ∩ v) = ∅ ∧ closure (C ∩ u) ∩ (C ∩ v) = ∅
      constructor
      · rw [Set.eq_empty_iff_forall_notMem]
        rintro y ⟨⟨_, hyu⟩, hycl⟩
        obtain ⟨z, hzu, hzC, hzv⟩ := mem_closure_iff.mp hycl u hu hyu
        have hz : z ∈ C ∩ (u ∩ v) := ⟨hzC, hzu, hzv⟩
        rw [hempty] at hz
        exact notMem_empty z hz
      · rw [Set.eq_empty_iff_forall_notMem]
        rintro y ⟨hycl, hyC, hyv⟩
        obtain ⟨z, hzv, hzC, hzu⟩ := mem_closure_iff.mp hycl v hv hyv
        have hz : z ∈ C ∩ (u ∩ v) := ⟨hzC, hzu, hzv⟩
        rw [hempty] at hz
        exact notMem_empty z hz
    have hcov : C = (C ∩ u) ∪ (C ∩ v) := by
      ext y
      constructor
      · intro hy
        rcases hsub hy with hyu | hyv
        · exact Or.inl ⟨hy, hyu⟩
        · exact Or.inr ⟨hy, hyv⟩
      · rintro (hy | hy)
        · exact hy.1
        · exact hy.1
    rcases h (C ∩ u) (C ∩ v) hsep hcov with e | e
    · have hm : x1 ∈ C ∩ u := ⟨hx1C, hx1u⟩
      rw [e] at hm
      exact notMem_empty x1 hm
    · have hm : x2 ∈ C ∩ v := ⟨hx2C, hx2v⟩
      rw [e] at hm
      exact notMem_empty x2 hm

end Engelking
