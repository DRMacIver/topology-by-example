import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.countable-intersection-union-remark. Countable intersections of open sets
need not be open: there is a space with a sequence of open sets whose intersection is not open. -/
theorem exists_countable_intersection_not_isOpen :
    ∃ (X : Type u) (τ : TopologicalSpace X) (U : ℕ → Set X),
      (∀ n, IsOpen[τ] (U n)) ∧ ¬ IsOpen[τ] (⋂ n, U n) := by
  -- Use the real line (lifted to `Type u`); the open intervals (-1/(n+1), 1/(n+1)) shrink to {0}.
  refine ⟨ULift.{u} ℝ, inferInstance,
    fun n => ULift.down ⁻¹' Ioo (-(1 / ((n : ℝ) + 1))) (1 / ((n : ℝ) + 1)), ?_, ?_⟩
  · intro n
    exact isOpen_Ioo.preimage continuous_uliftDown
  · -- The intersection is the preimage of {0}, which is not open since ℝ has no isolated points.
    have hint : (⋂ n : ℕ, ULift.down ⁻¹' Ioo (-(1 / ((n : ℝ) + 1))) (1 / ((n : ℝ) + 1)))
        = ULift.down ⁻¹' ({0} : Set ℝ) := by
      rw [← preimage_iInter]
      congr 1
      ext x
      simp only [mem_iInter, mem_Ioo, mem_singleton_iff]
      constructor
      · intro h
        by_contra hx
        have hpos : 0 < |x| := abs_pos.mpr hx
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
        have h1 := h n
        have h2 : |x| < 1 / ((n : ℝ) + 1) := by
          rw [abs_lt]; exact h1
        linarith
      · rintro rfl n
        have hp : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
        exact ⟨by linarith, by linarith⟩
    rw [hint]
    intro hopen
    have hopen' : IsOpen ({0} : Set ℝ) := by
      exact Homeomorph.ulift.isOpen_preimage.mp hopen
    exact not_isOpen_singleton (0 : ℝ) hopen'

/-- Engelking 1.3.D.countable-intersection-union-remark. Countable unions of closed sets
need not be closed: there is a space with a sequence of closed sets whose union is not closed. -/
theorem exists_countable_union_not_isClosed :
    ∃ (X : Type u) (τ : TopologicalSpace X) (F : ℕ → Set X),
      (∀ n, IsClosed[τ] (F n)) ∧ ¬ IsClosed[τ] (⋃ n, F n) := by
  obtain ⟨X, τ, U, hU, hnot⟩ := exists_countable_intersection_not_isOpen.{u}
  refine ⟨X, τ, fun n => (U n)ᶜ, fun n => (hU n).isClosed_compl, ?_⟩
  rw [← compl_iInter, isClosed_compl_iff]
  exact hnot

end Engelking
