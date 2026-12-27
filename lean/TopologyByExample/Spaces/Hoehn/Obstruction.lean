/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Contract
public import TopologyByExample.Spaces.Hoehn.Extract
public import TopologyByExample.Spaces.Hoehn.Limit
import TopologyByExample.Theorems.GraphApproxDescent
import TopologyByExample.Theorems.GraphApproxCompact
import TopologyByExample.Theorems.GraphApproxMesh

/-!
# A uniform obstruction to chainability

An arbitrarily fine one-ray cover of the inverse limit would descend to a
finite stage. The corresponding ranks could then be contracted through every
fold, giving impossible ranks on the identity map of the original star.
Compactness converts the cover obstruction into a large fibre of every map
to the interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace GraphApprox GraphApprox.Star
open TopologyByExample.OpenProblems.Solutions.IngramStar

theorem obstruction {k n : ℕ} (h : k ≤ n) :
    Special (down k n (origin 5)) ∧ ¬ Nonempty (Ranks (down k n)) := by
  induction h using Nat.decreasingInduction with
  | self =>
    rw [down_self]
    exact ⟨.inl rfl, no_ranks⟩
  | of_succ k h ih =>
    rw [down_first h]
    refine ⟨?_, fun ⟨R⟩ ↦ ih.2 (R.contract ih.1)⟩
    rcases ih.1.fold k with h | h <;> exact .inr ⟨_, h⟩

private theorem large_member (n : ℕ) {U : Vertex 1 → Set T} (hU : StarCover U) :
    ∃ u, ∃ x ∈ U u, ∃ y ∈ U u,
      1 / 3 ≤ dist (OdExpansion.coordinates _ (down 0 n x))
        (OdExpansion.coordinates _ (down 0 n y)) := by
  obtain ⟨hF, hn⟩ := obstruction (Nat.zero_le n)
  have h : ¬ (placement hF).Small U (1 / 3) := fun hs ↦ hn (ranks_of_small hF hU hs)
  unfold Placement.Small at h
  push Not at h
  obtain ⟨u, x, hx, y, hy, b, hb⟩ := h
  change 1 / 3 ≤ OdExpansion.height (down 0 n x) b - OdExpansion.height (down 0 n y) b at hb
  have hlt : b < 5 := by
    by_contra hge
    norm_num [OdExpansion.height, hge] at hb
  let i : Arm := ⟨b, hlt⟩
  refine ⟨u, x, hx, y, hy, le_trans ?_ (dist_le_pi_dist _ _ i)⟩
  rw [Real.dist_eq]
  simp only [OdExpansion.height, hlt, ↓reduceDIte] at hb
  exact hb.trans (le_abs_self _)

/-- Every cover by a chain has a member of large diameter in the zeroth projection. -/
theorem cover_obstruction {U : Vertex 1 → Set Space} (hU : StarCover U) :
    ∃ u, ∃ x ∈ U u, ∃ y ∈ U u,
      1 / 3 ≤ dist (OdExpansion.coordinates _ (stage 0 x))
        (OdExpansion.coordinates _ (stage 0 y)) := by
  obtain ⟨k, hk⟩ := hU.descend (Y := fun _ ↦ T) stage
    (fun {_ _} hij {x y} h ↦ by rw [← down_stage hij x, ← down_stage hij y, h])
    (fun h ↦ Subtype.ext (funext h)) surjective_stage
  obtain ⟨V, hV, hs⟩ := hk k le_rfl
  obtain ⟨u, a, ha, b, hb, h⟩ := large_member k hV
  obtain ⟨x, rfl⟩ := surjective_stage k a
  obtain ⟨y, rfl⟩ := surjective_stage k b
  rw [down_stage (Nat.zero_le _), down_stage (Nat.zero_le _)] at h
  exact ⟨u, x, hs u ha, y, hs u hb, h⟩

theorem collision (q : C(Space, unitInterval)) :
    ∃ x y, q x = q y ∧
      1 / 3 ≤ dist (OdExpansion.coordinates _ (stage 0 x))
        (OdExpansion.coordinates _ (stage 0 y)) := by
  let f : C(Space, Fin 1 → ℝ) :=
    ⟨fun x _ ↦ (q x).val, continuous_pi fun _ ↦ continuous_subtypeVal.comp q.continuous⟩
  let g := (OdExpansion.coordinates _).comp (stage 0)
  have h (ε : ℝ) (hε : 0 < ε) : ∃ x y, 1 / 3 ≤ dist (g x) (g y) ∧ dist (f x) (f y) < ε := by
    obtain ⟨U, hU, hdia⟩ := star_mesh f (fun x _ ↦ (q x).property.1)
      (fun _ _ _ _ _ ↦ Subsingleton.elim _ _) hε
    obtain ⟨u, x, hx, y, hy, hxy⟩ := cover_obstruction hU
    exact ⟨x, y, hxy, hdia u x hx y hy⟩
  obtain ⟨x, y, hf, hg⟩ := collision_of_arbitrarily_close f g h
  exact ⟨x, y, Subtype.ext (congrFun hf 0), hg⟩

private theorem uniform_bound {X : Type} [MetricSpace X] [CompactSpace X] (g : C(X, Fin 5 → ℝ)) :
    ∃ ε > 0, ∀ {x y : X}, dist x y < ε → dist (g x) (g y) < 1 / 3 :=
  Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous g.continuous) (1 / 3 : ℝ) (by norm_num)

/-- No continuous interval-valued maps have arbitrarily small fibres. -/
theorem large_fibre : letI := metric
    ∃ ε : ℝ, 0 < ε ∧ ∀ q : C(Space, unitInterval), ∃ x y, q x = q y ∧ ε ≤ dist x y := by
  let := metric
  let g := (OdExpansion.coordinates _).comp (stage 0)
  obtain ⟨ε, hε, hg⟩ := uniform_bound g
  refine ⟨ε, hε, fun q ↦ ?_⟩
  obtain ⟨x, y, hxy, hd⟩ := collision q
  exact ⟨x, y, hxy, le_of_not_gt (fun he ↦ hd.not_gt (hg he))⟩

end TopologyByExample.Hoehn
