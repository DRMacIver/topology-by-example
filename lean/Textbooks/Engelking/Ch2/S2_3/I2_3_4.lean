import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_3

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.3.4. For a family of spaces `X s`, indexed by `S`, and a family of nonempty
subsets `A s`, the product `∏ A s` is closed in the Cartesian product `∏ X s` if and only if
each `A s` is closed in `X s`. -/
theorem isClosed_pi_iff_forall_isClosed {S : Type u} {X : S → Type v}
    [∀ s, TopologicalSpace (X s)] (A : ∀ s, Set (X s)) (hA : ∀ s, A s ≠ ∅) :
    IsClosed (univ.pi A) ↔ ∀ s, IsClosed (A s) := by
  classical
  constructor
  · intro h s
    rw [← closure_subset_iff_isClosed]
    intro z hz
    obtain ⟨y, hy⟩ : (univ.pi A).Nonempty :=
      Set.univ_pi_nonempty_iff.2 fun t => Set.nonempty_iff_ne_empty.2 (hA t)
    -- the point `y` with its `s`-coordinate replaced by `z` lies in the closure of the product
    have hw : Function.update y s z ∈ closure (univ.pi A) := by
      rw [closure_pi_set, mem_univ_pi]
      intro i
      by_cases hi : i = s
      · rw [hi]
        simpa using hz
      · rw [Function.update_of_ne hi]
        exact subset_closure (hy i (mem_univ i))
    -- the product is closed, so this point is in it, and its `s`-coordinate is `z`
    rw [h.closure_eq] at hw
    simpa using hw s (mem_univ s)
  · intro h
    rw [← closure_subset_iff_isClosed]
    intro x hx
    simp only [closure_pi_set, mem_univ_pi] at hx
    rw [mem_univ_pi]
    intro s
    have hs := hx s
    rwa [(h s).closure_eq] at hs

end Engelking
