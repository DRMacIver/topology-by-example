/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Pick
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ApproximatesLinearOn
import Mathlib.Tactic.Abel

/-!
# A local perturbation of the identity

A displacement field with Lipschitz constant less than one on a
neighbourhood produces a continuous open map at the centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

theorem perturb_nhds {f : Pt → Pt} {k : ℝ} {U : Set Pt} (hu : U ∈ 𝓝 a)
    (hk : 0 ≤ k) (hk' : k < 1)
    (hf : ∀ x ∈ U, ∀ y ∈ U, dist (f x) (f y) ≤ k * dist x y) :
    map (fun x ↦ x + f x) (𝓝 a) = 𝓝 (a + f a) := by
  let e := ContinuousLinearEquiv.refl ℝ Pt
  have ha : ApproximatesLinearOn (fun x ↦ x + f x) (e : Pt →L[ℝ] Pt) U ⟨k, hk⟩ := by
    intro x hx y hy
    change ‖x + f x - (y + f y) - (x - y)‖ ≤ k * ‖x - y‖
    rw [show x + f x - (y + f y) - (x - y) = f x - f y by abel, ← dist_eq_norm,
      ← dist_eq_norm]
    exact hf x hx y hy
  have ht : (⟨k, hk⟩ : NNReal) < e.toNonlinearRightInverse.nnNorm⁻¹ := by
    change (⟨k, hk⟩ : NNReal) < ‖ContinuousLinearMap.id ℝ Pt‖₊⁻¹
    simp only [ContinuousLinearMap.nnNorm_id, inv_one]
    exact hk'
  exact ha.map_nhds_eq _ hu (.inr ht)

theorem Sheet.map_nhds (hp : Sheet π) (x : X) : map π (𝓝 x) = 𝓝 (π x) :=
  hp.openMap.map_nhds_eq hp.continuous.continuousAt

theorem ChartAt.inverse_nhds (hc : ChartAt π x r) (hp : Sheet π) (hy : y ∈ ball x r) :
    map (pick π x) (𝓝 (π y)) = 𝓝 y := by
  have he : (pick π x ∘ π) =ᶠ[𝓝 y] id := by
    filter_upwards [isOpen_ball.mem_nhds hy] with z hz
    exact hc.pick_apply hz
  rw [← hp.map_nhds, map_map, map_congr he, map_id]

end TopologyByExample.FixedPointIndex.Cubical
