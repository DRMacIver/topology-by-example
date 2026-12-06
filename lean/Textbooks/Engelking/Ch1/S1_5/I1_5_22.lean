import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

-- LOCAL DEF
open Classical in
/-- Engelking 1.5.22. The map from the real line to the two-point anti-discrete space that sends
the rationals to `0` (`false`) and the irrationals to `1` (`true`). -/
noncomputable def ratIrratMap : ℝ → TwoPointAntiDiscrete :=
  fun x => if x ∈ Set.range ((↑) : ℚ → ℝ) then false else true

/-- Engelking 1.5.22. The map `ratIrratMap` from the real line onto the two-point anti-discrete
space is surjective. -/
theorem ratIrratMap_surjective : Function.Surjective ratIrratMap := by
  -- The rational `0` goes to `0`, and the irrational `√2` goes to `1`.
  have hrat : (0 : ℝ) ∈ Set.range ((↑) : ℚ → ℝ) := ⟨0, Rat.cast_zero⟩
  have hirr : (√2 : ℝ) ∉ Set.range ((↑) : ℚ → ℝ) := irrational_sqrt_two
  have h0 : ratIrratMap 0 = false := by
    simp [ratIrratMap, hrat]
    rfl
  have h1 : ratIrratMap (√2) = true := by
    simp [ratIrratMap, hirr]
    rfl
  intro y
  cases y
  · exact ⟨0, h0⟩
  · exact ⟨√2, h1⟩

/-- Engelking 1.5.22. The map `ratIrratMap` from the real line to the two-point anti-discrete
space is an open mapping. -/
theorem ratIrratMap_isOpenMapping : IsOpenMapping ratIrratMap := by
  refine ⟨?_, fun A hA => ?_⟩
  · -- The only open sets of the anti-discrete target are `∅` and the whole space.
    rw [continuous_def]
    intro s hs
    rcases (TopologicalSpace.isOpen_top_iff s).1 hs with rfl | rfl
    · simp
    · simp
  · -- The image of an open set is `∅` or everything; a nonempty open set of `ℝ` contains both a
    -- rational and an irrational, so its image contains both `0` and `1`.
    rw [TopologicalSpace.isOpen_top_iff]
    rcases eq_or_ne A ∅ with rfl | hne
    · left
      simp
    · right
      have hne' : A.Nonempty := Set.ne_empty_iff_nonempty.1 hne
      obtain ⟨q, hqA⟩ :=
        (Rat.denseRange_cast : Dense (Set.range ((↑) : ℚ → ℝ))).exists_mem_open hA hne'
      obtain ⟨y, hyi, hyA⟩ := dense_irrational.exists_mem_open hA hne'
      have hx : ratIrratMap (q : ℝ) = false := by
        have hqr : (q : ℝ) ∈ Set.range ((↑) : ℚ → ℝ) := ⟨q, rfl⟩
        simp [ratIrratMap, hqr]
        rfl
      have hy : ratIrratMap y = true := by
        have hyn : y ∉ Set.range ((↑) : ℚ → ℝ) := hyi
        simp [ratIrratMap, hyn]
        rfl
      refine Set.eq_univ_of_forall fun b => ?_
      cases b
      · exact ⟨(q : ℝ), hqA, hx⟩
      · exact ⟨y, hyA, hy⟩

end Engelking
