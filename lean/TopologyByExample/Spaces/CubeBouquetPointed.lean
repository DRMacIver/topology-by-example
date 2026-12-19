/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.Sweep30Part05

/-!
# Pointed contractions of the convergent bouquet of cubes

Choose a block supporting the prescribed point. Project onto its cube by setting every
coordinate outside the block to zero. Linear interpolation from the identity to this
projection stays in each point's original cube. Interpolation from the projection to the
prescribed point stays in the chosen cube. Both stages fix that point and are continuous
coordinatewise, including at the origin.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses.BouquetOfCubes

private theorem interpolate (f g : C(BouquetOfCubes, BouquetOfCubes)) (x : BouquetOfCubes)
    (hx : f x = g x)
    (hs : ∀ y, ∃ n, ∀ k, k ∉ cubeBlock n → (f y).val k = 0 ∧ (g y).val k = 0) :
    f.HomotopicRel g {x} := by
  let F (p : I × BouquetOfCubes) (k : ℕ) := Icc.convexComb ((f p.2).val k) ((g p.2).val k) p.1
  have hF (p : I × BouquetOfCubes) : ∃ n, ∀ k, k ∉ cubeBlock n → F p k = 0 := by
    obtain ⟨n, hn⟩ := hs p.2
    refine ⟨n, fun k hk ↦ ?_⟩
    simp only [F, (hn k hk).1, (hn k hk).2, Icc.convexComb_eq]
  have hc : Continuous F := by
    apply continuous_pi
    intro k
    have hcoord (u : C(BouquetOfCubes, BouquetOfCubes)) :
        Continuous (fun p : I × BouquetOfCubes ↦ (u p.2).val k) :=
      (continuous_apply k).comp (continuous_subtypeVal.comp (u.continuous.comp continuous_snd))
    exact Icc.continuous_convexComb_prod.comp
      ((hcoord f).prodMk ((hcoord g).prodMk continuous_fst))
  refine ⟨{ toFun := fun p ↦ ⟨F p, hF p⟩
            continuous_toFun := hc.subtype_mk _
            map_zero_left := fun y ↦ Subtype.ext (funext fun k ↦ Icc.convexComb_zero _ _)
            map_one_left := fun y ↦ Subtype.ext (funext fun k ↦ Icc.convexComb_one _ _)
            prop' := ?_ }⟩
  rintro t y (rfl : y = x)
  apply Subtype.ext
  funext k
  change Icc.convexComb ((f y).val k) ((g y).val k) t = (f y).val k
  rw [hx, Icc.convexComb_eq]

/-- The convergent bouquet of cubes contracts to any prescribed point while keeping that
point fixed throughout. -/
public theorem homotopicRel_const (x : BouquetOfCubes) :
    (ContinuousMap.id BouquetOfCubes).HomotopicRel (ContinuousMap.const BouquetOfCubes x) {x} := by
  classical
  obtain ⟨n, hn⟩ := x.property
  let r (y : BouquetOfCubes) (k : ℕ) := if k ∈ cubeBlock n then y.val k else 0
  have hr (y : BouquetOfCubes) (k : ℕ) (hk : k ∉ cubeBlock n) : r y k = 0 := ite_eq_right hk
  have hc : Continuous r := by
    apply continuous_pi
    intro k
    by_cases hk : k ∈ cubeBlock n
    · simp only [r, hk, ↓reduceIte]
      exact (continuous_apply k).comp continuous_subtypeVal
    simp only [r, hk, ↓reduceIte]
    exact continuous_const
  let R : C(BouquetOfCubes, BouquetOfCubes) := ⟨fun y ↦ ⟨r y, n, hr y⟩, hc.subtype_mk _⟩
  have hfix : R x = x := by
    apply Subtype.ext
    funext k
    change r x k = x.val k
    by_cases hk : k ∈ cubeBlock n
    · exact ite_eq_left hk
    exact (hr x k hk).trans (hn k hk).symm
  refine (interpolate (ContinuousMap.id _) R x hfix.symm ?_).trans
    (interpolate R (ContinuousMap.const _ x) x hfix (fun y ↦ ⟨n, fun k hk ↦
      ⟨hr y k hk, hn k hk⟩⟩))
  intro y
  obtain ⟨m, hm⟩ := y.property
  refine ⟨m, fun k hk ↦ ⟨hm k hk, ?_⟩⟩
  change r y k = 0
  simp [r, hm k hk]

end TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses.BouquetOfCubes
