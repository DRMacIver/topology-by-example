import Engelking.Glossary.Ch6
import Engelking.Ch1.S1_5.I1_5_17
import Engelking.Ch6.S6_2.I6_2_7
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.8. A non-empty countable regular space is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_of_countable_nonempty_regular {X : Type u} [TopologicalSpace X]
    (hcount : Countable X) (hne : Nonempty X) (hreg : IsRegularSpace X) :
    IsStronglyZeroDimensional X := by
  -- By 1.5.17 the space is normal (and `T₁`), so Urysohn's lemma applies.
  have hnorm : IsNormalSpace X := isNormalSpace_of_countable_of_isRegularSpace X hcount hreg
  obtain ⟨ht1, hN⟩ := isNormalSpace_iff.1 hnorm
  have : NormalSpace X := hN
  -- Every point has a clopen neighbourhood inside any open set containing it.
  have hclopen : ∀ x : X, ∀ V : Set X, IsOpen V → x ∈ V →
      ∃ W : Set X, IsClopen W ∧ x ∈ W ∧ W ⊆ V := by
    intro x V hV hxV
    obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x)) hV.isClosed_compl
      (Set.disjoint_singleton_left.2 (fun h => h hxV))
    have hfx : f x = 0 := hf0 (Set.mem_singleton x)
    have hfout : ∀ y, y ∉ V → f y = 1 := fun y hy => hf1 hy
    -- Since `X` is countable, some `r ∈ (0,1)` is not a value of `f`.
    obtain ⟨r, hr01, hrf⟩ : ∃ r ∈ Ioo (0:ℝ) 1, r ∉ Set.range (⇑f) := by
      by_contra hcon
      have hsub : Ioo (0:ℝ) 1 ⊆ Set.range (⇑f) := fun r hr => by
        by_contra h
        exact hcon ⟨r, hr, h⟩
      have hc : (Ioo (0:ℝ) 1).Countable := (Set.countable_range (⇑f)).mono hsub
      exact absurd (Cardinal.Real.Ioo_countable_iff.1 hc) (by norm_num)
    have heq : {y | f y < r} = {y | f y ≤ r} := by
      ext y
      constructor
      · intro h
        exact le_of_lt (show f y < r from h)
      · intro h
        exact lt_of_le_of_ne h (fun e => hrf ⟨y, e⟩)
    have hclosed : IsClosed {y | f y < r} := by
      rw [heq]
      exact isClosed_le f.continuous continuous_const
    have hopen : IsOpen {y | f y < r} := isOpen_lt f.continuous continuous_const
    refine ⟨{y | f y < r}, ⟨hclosed, hopen⟩, ?_, ?_⟩
    · show f x < r
      rw [hfx]
      exact hr01.1
    · intro y hy
      by_contra hyV
      have h1 : f y = 1 := hfout y hyV
      have h2 : f y < r := hy
      linarith [hr01.2]
  -- Hence the clopen sets form a base, so `X` is zero-dimensional.
  have hB : TopologicalSpace.IsTopologicalBasis {s : Set X | IsClopen s} :=
    TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h.isOpen) (fun a V haV hV => by
      obtain ⟨W, hW, haW, hWV⟩ := hclopen a V hV haV
      exact ⟨W, hW, haW, hWV⟩)
  have hZ : ZeroDimensionalSpace X := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.2 hB
  have hZD : IsZeroDimensional X := isZeroDimensional_iff.2 ⟨hne, ht1, hZ⟩
  -- A countable space is Lindelöf, and the regular Lindelöf space is `T₃`.
  have hL : IsLindelofSpace X := isLindelofSpace_iff_mathlib.2 ⟨isRegularSpace_iff_t3Space.1 hreg, inferInstance⟩
  exact isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hZD hL

end Engelking
