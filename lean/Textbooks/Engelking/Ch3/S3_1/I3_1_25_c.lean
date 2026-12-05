import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_4.I1_4_20

open Set Topology

namespace Engelking

universe u

/-- Auxiliary: the space `A(𝔪)` is Hausdorff. Two distinct points can be separated: if neither
is the accumulation point `none`, the singleton of one of them and its complement do the job; if
one of them is `none`, then the other point `y` gives the pair `{y}ᶜ ∋ none`, `{y}`. -/
private theorem aSpace_t2 (m : Cardinal.{u}) : T2Space (ASpace m) := by
  refine ⟨fun x y hxy => ?_⟩
  by_cases hx : x = none
  · subst hx
    have hy : y ≠ none := fun h => hxy h.symm
    have hOu : IsOpen ({y}ᶜ : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton y))
    have hOv : IsOpen ({y} : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inl fun h => hy (mem_singleton_iff.1 h).symm)
    exact ⟨{y}ᶜ, {y}, hOu, hOv, mem_compl_singleton_iff.2 (fun h => hy (mem_singleton_iff.1 h).symm),
      mem_singleton y, disjoint_compl_left⟩
  · have hOu : IsOpen ({x} : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inl fun h => hx (mem_singleton_iff.1 h).symm)
    have hOv : IsOpen ({x}ᶜ : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton x))
    exact ⟨{x}, {x}ᶜ, hOu, hOv, mem_singleton x, mem_compl_singleton_iff.2 hxy.symm,
      disjoint_compl_right⟩

/-- Auxiliary: the space `A(𝔪)` is compact (quasi-compact). Given an open cover, one member
contains the accumulation point `none`; its complement is finite, so finitely many further
members cover the remaining points. -/
private theorem aSpace_compact (m : Cardinal.{u}) : CompactSpace (ASpace m) := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov => ?_⟩
  obtain ⟨i0, hi0⟩ := mem_iUnion.1 (hcov (mem_univ (none : ASpace m)))
  have hfin : (U i0)ᶜ.Finite := by
    rcases (isOpen_aSpace_iff m (U i0)).1 (hU i0) with h | h
    · exact absurd hi0 h
    · exact h
  choose g hg using fun x : ASpace m => mem_iUnion.1 (hcov (mem_univ x))
  refine ⟨insert i0 (hfin.toFinset.image g), fun x _ => ?_⟩
  by_cases hx : x ∈ U i0
  · exact mem_iUnion₂.2 ⟨i0, Finset.mem_insert_self _ _, hx⟩
  · have hxF : x ∈ hfin.toFinset := (Set.Finite.mem_toFinset hfin).2 hx
    exact mem_iUnion₂.2 ⟨g x, Finset.mem_insert_of_mem (Finset.mem_image_of_mem g hxF), hg x⟩

/-- Engelking 3.1.25.c. For every infinite cardinal `𝔪`, the space `A(𝔪)` (`ASpace m`, the
space of Example 1.4.20 with the topology of Example 1.1.8) is compact. -/
theorem isCompactSpace_aSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    Engelking.IsCompactSpace (ASpace m) := by
  -- The argument does not use `𝔪 ≥ ℵ₀`: the same proof works for every cardinal.
  have _unused := hm
  exact isCompactSpace_iff.2 ⟨aSpace_t2 m, aSpace_compact m⟩

end Engelking
