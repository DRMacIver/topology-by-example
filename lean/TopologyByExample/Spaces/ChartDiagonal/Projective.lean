/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartDiagonal.Paths
public import TopologyByExample.Theorems.CountablePunctures
import all TopologyByExample.Spaces.ChartDiagonal.Fibres

/-!
# A non-Menger image of the twisted ray manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ChartDiagonal

noncomputable section

open NormalSurface SpecialAronszajn
open scoped Cardinal

variable (h : (𝔠 : Cardinal.{0}) = ℵ₁)

namespace Ray

/-- The abscissae of the rays already included by the chart. -/
def early (k : Stage) : Set ℝ := {x | (seed h).rank x ≤ k}

theorem early_countable (k : Stage) : (early h k).Countable := by
  refine ((countable_ini k).image (seed h).rank.symm).mono ?_
  exact fun x hx ↦ ⟨(seed h).rank x, hx, Equiv.symm_apply_apply _ _⟩

/-- One chart already sees a countable dense set of abscissae. -/
theorem early_dense : ∃ k, Dense (early h k) := by
  have : Nonempty Stage := ⟨(seed h).rank 0⟩
  obtain ⟨D, hc, hd⟩ := exists_countable_dense ℝ
  obtain ⟨k, hk⟩ := CountableStages.bounded (hc.image (seed h).rank)
  exact ⟨k, hd.mono fun x hx ↦ (show (seed h).rank x < k from hk ⟨x, hx, rfl⟩).le⟩

/-- Outside the chart the first coordinate misses just these abscissae. -/
theorem outside (k : Stage) (p : Space h) (hp : (observe h k p).1.2 = 1) :
    (observe h k p).1.1.1 ∉ early h k := by
  let q : Total Point := p
  intro hx
  have hm : q.base ∈ ((seed h).row k).domain := by
    rw [((seed h).entry k).domain]
    exact Or.inr hx
  exact (show (observe h k p).1.2 < 1 from hm).ne hp

end Ray

/-- A closed level of an observation maps onto the complement of a
countable dense subset of the real line. -/
theorem not_projectively_menger : ¬ ProjectivelyMenger (Space h) := by
  obtain ⟨k, hd⟩ := Ray.early_dense h
  have hh := (closure_test h).1 k
  let S := {p : Space h | (observe h k p).1.2 = 1}
  have hc : IsClosed S := isClosed_eq hh.fst.snd continuous_const
  let f : S → ↥(Ray.early h k)ᶜ :=
    fun p ↦ ⟨(observe h k p.val).1.1.1, Ray.outside h k p.val p.property⟩
  have hf : Continuous f := (hh.fst.fst.fst.comp continuous_subtypeVal).subtype_mk _
  have := perfect h
  refine CountablePunctures.not_projective hc hc.isGδ (Ray.early_countable h k) hd hf ?_
  intro x
  let p : Space h := (⟨⟨x.val, 0⟩, 0⟩ : Total Point)
  have hp : p ∈ S := congrArg (fun z ↦ z.1.2)
    (Ray.late h k p le_rfl (lt_of_not_ge x.property))
  exact ⟨⟨p, hp⟩, Subtype.ext rfl⟩

end

end TopologyByExample.ChartDiagonal
