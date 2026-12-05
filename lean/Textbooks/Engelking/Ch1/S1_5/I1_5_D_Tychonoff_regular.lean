import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.5.D.Tychonoff-regular. A Tychonoff space is regular: a continuous separating
function gives the two disjoint open sets needed for the regularity condition. -/
theorem isRegularSpace_of_isTychonoff (h : IsTychonoff X) : IsRegularSpace X := by
  unfold IsTychonoff at h
  obtain ⟨hT1, hf⟩ := h
  refine ⟨hT1, fun x F hF hx => ?_⟩
  obtain ⟨f, hfc, hfx, hfF⟩ := hf x F hF hx
  -- Compose with the inclusion `I ⊆ ℝ`, so that the two sets are preimages of half-lines.
  have hg : Continuous fun y => (f y : ℝ) := continuous_subtype_val.comp hfc
  refine ⟨{y | (f y : ℝ) < 1 / 2}, {y | 1 / 2 < (f y : ℝ)}, isOpen_lt hg continuous_const,
    isOpen_lt continuous_const hg, ?_, fun y hy => ?_, ?_⟩
  · show (f x : ℝ) < 1 / 2
    rw [hfx]
    norm_num
  · show 1 / 2 < (f y : ℝ)
    rw [hfF y hy]
    norm_num
  · ext y
    simp only [mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and, not_lt]
    intro h1
    linarith

end Engelking
