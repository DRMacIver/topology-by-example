/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Late
public import TopologyByExample.Theorems.ChartDiagonal.Images

/-!
# Perfect normality of the translation bundle

For early points the finite projection retains all three local
coordinates. For late points the collapsed projection suffices to test
closure. Thus each closed set is detected by every sufficiently late
projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface SpecialAronszajn

namespace Atlas

-- The topology on the labels comes from the chosen plan.
set_option linter.concreteInstances false
variable [t : TopologicalSpace Point] {e : Plan} (ht : t = e.space)
variable (A : Atlas e) [u : TopologicalSpace (Total Point)]
  (hu : u = (A.bundle ht).space)

include hu

/-- Sufficiently late finite projections detect closure of any fixed set. -/
theorem detects : Detects (fun i ↦ projection (e.row i) (A.g i)) := by
  intro B
  obtain ⟨D, hd, _, i, hi⟩ := A.saturation ht hu B
  refine ⟨i, fun j hj p hp ↦ ?_⟩
  by_cases hm : p.base ∈ (e.row j).domain
  · exact projection_early (A.embedding ht hu j) hm hp
  have h : MapsTo Prod.fst (projection (e.row j) (A.g j) '' B)
      ((fun p ↦ (forget p, (e.row j).z p.base)) '' B) := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨x, hx, rfl⟩
  have h' : MapsTo Prod.fst ((fun p ↦ (forget p, (e.row j).z p.base)) '' B)
      (forget '' B) := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨x, hx, rfl⟩
  apply closure_mono hd (hi p (fun he ↦ hm ((e.extendsOfLE hj).sub he)) _)
  exact h'.closure continuous_fst (h.closure continuous_fst hp)

/-- Perfect normality follows by separating images in Euclidean space. -/
theorem perfect : PerfectlyNormalSpace (Total Point) :=
  (A.detects ht hu).perfect (A.continuous_projection ht hu)

omit hu u in
theorem identifies (i : Stage) : ¬ Injective (projection (e.row i) (A.g i)) := by
  obtain ⟨j, hj⟩ := exists_gt i
  let p : Point := ⟨origin e j, 0⟩
  have hp : p ∉ (e.row i).domain := by
    rw [(e.entry _).domain]
    simp [p, Plan.seen, origin, hj.not_ge]
  intro hi
  have hz (r : ℝ) : projection (e.row i) (A.g i) ⟨p, r⟩ = ((collapse p, 1), 0) :=
    projection_late (p := ⟨p, r⟩) (f := e.row i) (g := A.g i) hp
  have he : (⟨p, 0⟩ : Total Point) = ⟨p, 1⟩ := hi ((hz 0).trans (hz 1).symm)
  exact (zero_ne_one : (0 : ℝ) ≠ 1) (congrArg Total.label he)

/-- No countable family of open sets can separate all ordered pairs of
points. -/
theorem no_separation (U : Set (Set (Total Point))) (hc : U.Countable)
    (ho : ∀ V ∈ U, IsOpen V) :
    ∃ p q : Total Point, p ≠ q ∧ ∀ V ∈ U, p ∈ V ↔ q ∈ V := by
  have hb (S : Set Stage) (hs : S.Countable) : BddAbove S := by
    obtain ⟨j, hj⟩ := CountableStages.bounded hs
    exact ⟨j, fun _ hy ↦ (hj hy).le⟩
  obtain ⟨i, hi⟩ := (A.detects ht hu).constant hb hc ho
  have hn := A.identifies i
  unfold Injective at hn
  push Not at hn
  obtain ⟨p, q, he, hne⟩ := hn
  exact ⟨p, q, hne, fun V hv ↦ ⟨hi V hv p q he, hi V hv q p he.symm⟩⟩

end Atlas

end TopologyByExample.ChartDiagonal
