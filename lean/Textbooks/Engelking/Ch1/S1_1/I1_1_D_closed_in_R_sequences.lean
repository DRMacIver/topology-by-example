import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_9

open Set Topology

namespace Engelking

/-- Engelking 1.1.D.closed-in-R-sequences. A set `A` of reals is closed if and only if every
convergent sequence of points of `A` has its limit in `A`. -/
theorem isClosed_iff_forall_tendsto_mem_real (A : Set ℝ) :
    IsClosed A ↔
      ∀ (x : ℕ → ℝ) (p : ℝ), (∀ n, x n ∈ A) → Filter.Tendsto x Filter.atTop (𝓝 p) → p ∈ A := by
  constructor
  · -- If `A` is closed, the limit of a convergent sequence in `A` cannot lie outside `A`:
    -- eventually the terms lie in `A`, and a closed set contains such limits.
    intro hA x p hxA hlim
    exact hA.mem_of_tendsto hlim (Filter.Eventually.of_forall hxA)
  · -- Conversely, a point of the closure of `A` is the limit of a sequence in `A`
    -- (ℝ is first countable), so the hypothesis puts it in `A`.
    intro h
    rw [← closure_subset_iff_isClosed]
    intro p hp
    obtain ⟨x, hxA, hlim⟩ := mem_closure_iff_seq_limit.mp hp
    exact h x p hxA hlim

end Engelking
