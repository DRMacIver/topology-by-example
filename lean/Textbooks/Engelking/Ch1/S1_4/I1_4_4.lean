import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_2.I1_2_2
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.4. In the Sorgenfrey line, a basic set `[x, r)` (with `x < r`, `r` rational) is
both open and closed. -/
theorem isClopen_sorgenfreyLine_Ico (x : ℝ) (r : ℚ) (hxr : x < r) :
    IsClopen (X := SorgenfreyLine) {p : SorgenfreyLine | x ≤ (id p : ℝ) ∧ (id p : ℝ) < (r : ℝ)} := by
  -- The set `[x, r)` is a member of the Sorgenfrey base, hence open.
  have basic : ∀ (a : ℝ) (q : ℚ), a < (q : ℝ) → IsOpen (X := SorgenfreyLine) (Set.Ico (α := ℝ) a (q : ℝ)) :=
    fun a q h => (isOpen_sorgenfreyLine_iff _).2
      ⟨{Set.Ico (α := ℝ) a (q : ℝ)}, singleton_subset_iff.2 ⟨a, q, h, rfl⟩, (sUnion_singleton _).symm⟩
  have hO : IsOpen (X := SorgenfreyLine) {p : SorgenfreyLine | x ≤ (id p : ℝ) ∧ (id p : ℝ) < (r : ℝ)} :=
    basic x r hxr
  -- Its complement is open: every point of it has a basic neighbourhood `[p, q)` inside it.
  have hC : IsOpen (X := SorgenfreyLine)
      {p : SorgenfreyLine | ¬ (x ≤ (id p : ℝ) ∧ (id p : ℝ) < (r : ℝ))} := by
    rw [isOpen_iff_forall_mem_open]
    intro p hp
    rcases lt_or_ge (id p : ℝ) x with h | h
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
      refine ⟨Set.Ico (α := ℝ) (id p : ℝ) (q : ℝ), ?_, basic _ _ hq1, ⟨le_rfl, hq1⟩⟩
      intro y hy
      show ¬ (x ≤ (id y : ℝ) ∧ (id y : ℝ) < (r : ℝ))
      intro h2
      have hy2 : (id y : ℝ) < q := hy.2
      exact lt_irrefl _ (lt_of_lt_of_le (hy2.trans hq2) h2.1)
    · have hr : (r : ℝ) ≤ id p := by
        by_contra h'
        exact hp ⟨h, lt_of_not_ge h'⟩
      obtain ⟨q, hq⟩ := exists_rat_gt (id p : ℝ)
      refine ⟨Set.Ico (α := ℝ) (id p : ℝ) (q : ℝ), ?_, basic _ _ hq, ⟨le_rfl, hq⟩⟩
      intro y hy
      show ¬ (x ≤ (id y : ℝ) ∧ (id y : ℝ) < (r : ℝ))
      intro h2
      have hy1 : (id p : ℝ) ≤ id y := hy.1
      exact lt_irrefl _ (lt_of_le_of_lt (hr.trans hy1) h2.2)
  refine ⟨?_, hO⟩
  rw [← isOpen_compl_iff]
  exact hC

/-- Engelking 1.4.4. In the Sorgenfrey line, the indicator-type formula that takes the value `0` on a
basic set `[x, r)` and `1` elsewhere defines a continuous function into the unit interval. -/
theorem continuous_sorgenfreyLine_indicator_Ico (x : ℝ) (r : ℚ) (hxr : x < r) :
    Continuous (fun y : SorgenfreyLine =>
      if x ≤ (id y : ℝ) ∧ (id y : ℝ) < (r : ℝ) then (0 : unitInterval) else (1 : unitInterval)) := by
  classical
  have hC := isClopen_sorgenfreyLine_Ico x r hxr
  -- A clopen set has empty frontier, so the boundary hypothesis of the piecewise lemma is trivial.
  have hfr : frontier {p : SorgenfreyLine | x ≤ (id p : ℝ) ∧ (id p : ℝ) < (r : ℝ)} = ∅ := by
    rw [frontier, hC.1.closure_eq, hC.2.interior_eq, sdiff_self]
  refine continuous_if (f := fun _ => (0 : unitInterval)) (g := fun _ => (1 : unitInterval))
    ?_ continuousOn_const continuousOn_const
  intro a ha
  simp [hfr] at ha

end Engelking
