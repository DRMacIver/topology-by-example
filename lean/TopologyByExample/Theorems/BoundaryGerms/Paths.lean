/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Charts
public import Mathlib.Topology.Path
import Mathlib.Tactic.TypeStar

/-!
# Lifting paths off the duplication locus

A path avoiding all duplications except possibly at the
endpoints lifts with arbitrary choices of its two endpoints.
The two endpoint charts agree on the open interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Attachment

variable {P M : Type*} [TopologicalSpace P] [TopologicalSpace M] (D : Attachment P M)

open scoped unitInterval

theorem lift_path {x y : D.Space} {p : I → M} (hc : Continuous p)
    (hx : p 0 = D.project x) (hy : p 1 = D.project y)
    (hm : ∀ t, t ≠ 0 → t ≠ 1 → p t ∉ range D.place) :
    ∃ q : Path x y, D.project ∘ q = p := by
  obtain ⟨K, m, rfl⟩ := D.covers x
  obtain ⟨L, u, rfl⟩ := D.covers y
  rw [D.section_chart] at hx hy
  let g (t : I) := if t = 1 then D.chart L (p t) else D.chart K (p t)
  have hg (t : I) (ht : t ≠ 0) : g t = D.chart L (p t) := by
    unfold g
    split
    · rfl
    next hn => rw [D.off _ (hm t ht hn), D.off _ (hm t ht hn)]
  have cg : Continuous g := by
    apply continuous_iff_continuousAt.mpr
    intro t
    by_cases ht : t = 0
    · subst t
      refine ((D.continuous_chart K).comp hc).continuousAt.congr ?_
      filter_upwards [compl_singleton_mem_nhds_iff.mpr (zero_ne_one (α := I))] with t ht
      exact (ite_eq_right ht).symm
    refine ((D.continuous_chart L).comp hc).continuousAt.congr ?_
    filter_upwards [compl_singleton_mem_nhds_iff.mpr ht] with r hr
    exact (hg r hr).symm
  have hg₀ : g 0 = D.chart K m := by simp [g, hx]
  have hg₁ : g 1 = D.chart L u := by simp [g, hy]
  refine ⟨⟨⟨g, cg⟩, hg₀, hg₁⟩, ?_⟩
  ext t
  change D.project (g t) = p t
  unfold g
  split <;> exact D.section_chart _ _

end Attachment

end TopologyByExample.BoundaryGerms
