/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Sequence
public import TopologyByExample.Spaces.Hoehn.Contract
public import TopologyByExample.Spaces.Hoehn.Extract
import TopologyByExample.Theorems.GraphApproxDescent
import TopologyByExample.Theorems.GraphApproxCompact
import TopologyByExample.Theorems.GraphApproxMesh

/-!
# The obstruction for an arbitrary schedule of folds

Rank contraction uses only the first fold of a composite, and applies
to every possible choice at that level. A one-ray cover descended to
any stage must therefore have a member large in the zeroth projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn OdSpace GraphApprox GraphApprox.Star
open TopologyByExample.OpenProblems.Solutions.IngramStar

variable (a : ℕ → ℕ)

/-- The composite between two stages still obstructs line ranks. -/
theorem obstruction {i n : ℕ} (h : i ≤ n) :
    ∃ F : T → T, (∀ x, F (proj a n x) = proj a i x) ∧
      Special (F (origin 5)) ∧ ¬ Nonempty (Ranks F) := by
  induction h using Nat.decreasingInduction with
  | self => exact ⟨id, fun _ ↦ rfl, .inl rfl, no_ranks⟩
  | of_succ i _ ih =>
    obtain ⟨F, hf, hs, hr⟩ := ih
    refine ⟨fold (a i) ∘ F, fun x ↦ by rw [comp_apply, hf, fold_proj], ?_,
      fun ⟨R⟩ ↦ hr (R.contract hs)⟩
    rcases hs.fold (a i) with h | h <;> exact .inr ⟨_, h⟩

private theorem large_member (n : ℕ) {U : Vertex 1 → Set T} (hU : StarCover U) :
    ∃ u, ∃ x : Model a, proj a n x ∈ U u ∧ ∃ y : Model a, proj a n y ∈ U u ∧
      1 / 3 ≤ dist (OdExpansion.coordinates _ (proj a 0 x))
        (OdExpansion.coordinates _ (proj a 0 y)) := by
  obtain ⟨F, hf, hF, hn⟩ := obstruction a (Nat.zero_le n)
  have h : ¬ (placement hF).Small U (1 / 3) := fun hs ↦ hn (ranks_of_small hF hU hs)
  unfold Placement.Small at h
  push Not at h
  obtain ⟨u, x, hx, y, hy, b, hb⟩ := h
  change 1 / 3 ≤ OdExpansion.height (F x) b - OdExpansion.height (F y) b at hb
  have hlt : b < 5 := by
    by_contra hge
    norm_num [OdExpansion.height, hge] at hb
  obtain ⟨v, rfl⟩ := surjective_proj a n x
  obtain ⟨w, rfl⟩ := surjective_proj a n y
  rw [hf, hf] at hb
  refine ⟨u, v, hx, w, hy, le_trans ?_ (dist_le_pi_dist _ _ (⟨b, hlt⟩ : Arm))⟩
  rw [Real.dist_eq]
  simp only [OdExpansion.height, hlt, ↓reduceDIte] at hb
  exact hb.trans (le_abs_self _)

theorem cover_obstruction {U : Vertex 1 → Set (Model a)} (hU : StarCover U) :
    ∃ u, ∃ x ∈ U u, ∃ y ∈ U u,
      1 / 3 ≤ dist (OdExpansion.coordinates _ (proj a 0 x))
        (OdExpansion.coordinates _ (proj a 0 y)) := by
  obtain ⟨k, hk⟩ := hU.descend (Y := fun _ ↦ T) (proj a)
    (fun {_ _} hij ↦ proj_eq_of_le a hij)
    (fun h ↦ Subtype.ext (funext h)) (surjective_proj a)
  obtain ⟨V, hV, hs⟩ := hk k le_rfl
  obtain ⟨u, x, hx, y, hy, h⟩ := large_member a k hV
  exact ⟨u, x, hs u hx, y, hs u hy, h⟩

theorem collision (q : C(Model a, unitInterval)) :
    ∃ x y, q x = q y ∧
      1 / 3 ≤ dist (OdExpansion.coordinates _ (proj a 0 x))
        (OdExpansion.coordinates _ (proj a 0 y)) := by
  let f : C(Model a, Fin 1 → ℝ) :=
    ⟨fun x _ ↦ (q x).val, continuous_pi fun _ ↦ continuous_subtypeVal.comp q.continuous⟩
  let g := (OdExpansion.coordinates _).comp (proj a 0)
  have h (ε : ℝ) (hε : 0 < ε) : ∃ x y, 1 / 3 ≤ dist (g x) (g y) ∧ dist (f x) (f y) < ε := by
    obtain ⟨U, hU, hdia⟩ := star_mesh f (fun x _ ↦ (q x).property.1)
      (fun _ _ _ _ _ ↦ Subsingleton.elim _ _) hε
    obtain ⟨u, x, hx, y, hy, hxy⟩ := cover_obstruction a hU
    exact ⟨x, y, hxy, hdia u x hx y hy⟩
  obtain ⟨x, y, hf, hg⟩ := collision_of_arbitrarily_close f g h
  exact ⟨x, y, Subtype.ext (congrFun hf 0), hg⟩

private theorem uniform_bound {X : Type} [MetricSpace X] [CompactSpace X] (g : C(X, Fin 5 → ℝ)) :
    ∃ ε > 0, ∀ {x y : X}, dist x y < ε → dist (g x) (g y) < 1 / 3 :=
  Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous g.continuous) (1 / 3 : ℝ) (by norm_num)

/-- Every continuous map into the interval has a uniformly large fibre. -/
theorem large_fibre : letI := modelMetric a
    ∃ ε : ℝ, 0 < ε ∧ ∀ q : C(Model a, unitInterval), ∃ x y, q x = q y ∧ ε ≤ dist x y := by
  let := modelMetric a
  let g := (OdExpansion.coordinates _).comp (proj a 0)
  obtain ⟨ε, hε, hg⟩ := uniform_bound g
  refine ⟨ε, hε, fun q ↦ ?_⟩
  obtain ⟨x, y, hxy, hd⟩ := collision a q
  exact ⟨x, y, hxy, le_of_not_gt (fun he ↦ hd.not_gt (hg he))⟩

end TopologyByExample.HoehnCopies
