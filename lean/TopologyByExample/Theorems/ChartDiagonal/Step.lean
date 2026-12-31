/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Fresh
public import TopologyByExample.Theorems.ChartDiagonal.History

/-!
# One stage of the lifted construction

Choose the slope first, then meet the countably many requests by the
remaining translation. On all previous strips both changes of origin
are continuous. On the new ray the translation estimate follows from
the choice of the slope alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface SpecialAronszajn

-- The topology on the labels comes from the chosen plan.
set_option linter.concreteInstances false
variable [t : TopologicalSpace Point] {e : Plan} (ht : t = e.space)

include ht

/-- Extend all the earlier translation coordinates across one new ray. -/
theorem step {i : Stage} {G : Iio i → Point → ℝ} (h : History e i G) :
    ∃ k : Point → ℝ, Ready e i k ∧
      ∀ j : Iio i, ContinuousOn (k - G j) (e.row j).domain := by
  let a := origin e i
  obtain ⟨g, hg⟩ := h.join ht
  obtain ⟨L, hl⟩ := exists_controls (e.coord_embedding ht i) (h.old ht hg)
  have hc := e.continuous_collapse ht
  have hz := e.continuous_height ht i
  have hf : Continuous (e.row i).coord := hc.fst.prodMk hz
  obtain ⟨F, hF⟩ := capture hc hf (tilt (e.row i) a g L) (requests_countable e i) a
  let k := tilt (e.row i) a g L + offset a F
  have hh : ∀ j : Iio i, ContinuousOn (k - G j) (e.row j).domain := by
    intro j
    have hd : ContinuousOn (k - g) (e.row j).domain :=
      (tilt_change hc hz F).mono (fun _ hp ↦ earlier_gap e j.property hp)
    rw [← sub_add_sub_cancel k g (G j)]
    exact hd.add (hg j)
  refine ⟨k, ⟨?_, hF⟩, hh⟩
  rintro ⟨x, y⟩ hp
  by_cases he : x = a
  · subst x
    exact hl.steep hz hc.fst (origin_domain e i) F y
  exact h.old ht hh _ hp he

end TopologyByExample.ChartDiagonal
