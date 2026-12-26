/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Control
public import TopologyByExample.Spaces.InjectiveGroup.Minimize
import Mathlib.Tactic.Linarith
import Mathlib.Topology.MetricSpace.Lipschitz

/-!
# Worst-case loss with a distance penalty

The supremum of the adjusted losses inherits the midpoint estimate. Its
minimizer varies uniformly with the point at which the extension is evaluated.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

open scoped Uniformity SetRel NNReal

noncomputable section

variable {X : Type*} [UniformSpace X] {Y : Type*} [MetricSpace Y] {A : Set X}
  {f : A → Y}

namespace Control

variable (C : Control f) (L : Loss Y)

/-- Worst loss at a trial value, discounting distant observations. -/
def risk (x : X) (y : Y) : ℝ := ⨆ a : A, L.eval y (f a) - C.cost x a

theorem le_risk (x : X) (y : Y) (a : A) :
    L.eval y (f a) - C.cost x a ≤ C.risk L x y := by
  refine le_ciSup (f := fun b : A ↦ L.eval y (f b) - C.cost x b) ⟨1, ?_⟩ a
  rintro _ ⟨b, rfl⟩
  exact (sub_le_self _ (C.nonneg _ _)).trans ((L.upper _ _).trans (L.dist_le_one _ _))

variable [Nonempty A]

theorem risk_change (x x' : X) (y y' : Y) :
    C.risk L x y ≤ C.risk L x' y' + 2 * dist y y' + C.cost x' x := by
  apply ciSup_le
  intro a
  linarith only [L.lip y y' (f a), C.triangle x' x a, C.le_risk L x' y' a]

theorem risk_continuous (x : X) : Continuous (C.risk L x) := by
  have h (y z : Y) : C.risk L x y ≤ C.risk L x z + 2 * dist y z := by
    simpa only [C.self, add_zero] using C.risk_change L x x y z
  refine LipschitzWith.continuous (K := 2) (LipschitzWith.of_dist_le_mul fun y z ↦ ?_)
  rw [Real.dist_eq, NNReal.coe_ofNat, abs_le]
  have hz := h z y
  rw [dist_comm] at hz
  constructor <;> linarith only [h y z, hz]

theorem risk_mid (x : X) (y z : Y) :
    C.risk L x (L.mid y z) ≤
      (C.risk L x y + C.risk L x z) / 2 - dist y z ^ 2 / 4 := by
  apply ciSup_le
  intro a
  linarith only [L.deficit y z (f a), C.le_risk L x y a, C.le_risk L x z a]

theorem exists_best [CompleteSpace Y] (x : X) :
    ∃ y, ∀ z, C.risk L x y ≤ C.risk L x z := by
  obtain ⟨a⟩ := ‹Nonempty A›
  have : Nonempty Y := ⟨f a⟩
  apply exists_minimum (C.risk_continuous L x) _ L.mid (C.risk_mid L x)
  refine ⟨-C.cost x a, ?_⟩
  rintro _ ⟨y, rfl⟩
  linarith only [L.lower y (f a), sq_nonneg (dist y (f a)), C.le_risk L x y a]

theorem best_eq {a : A} {y : Y} (h : ∀ z, C.risk L a y ≤ C.risk L a z) :
    y = f a := by
  have h0 : C.risk L a (f a) ≤ 0 :=
    ciSup_le fun b ↦ sub_nonpos.mpr ((L.upper _ _).trans (C.dom a b))
  apply dist_eq_zero.mp
  nlinarith only [C.le_risk L a y a, h (f a), h0, C.self a, L.lower y (f a)]

theorem best_close {x x' : X} {y y' : Y}
    (h : ∀ z, C.risk L x y ≤ C.risk L x z) (h' : ∀ z, C.risk L x' y' ≤ C.risk L x' z) :
    dist y y' ^ 2 ≤ 4 * C.cost x x' := by
  have a := C.risk_change L x x' y' y'
  have b := C.risk_change L x' x y y
  rw [dist_self, C.symm] at a
  rw [dist_self] at b
  linarith only [a, b, h (L.mid y y'), C.risk_mid L x y y', h' y]

end Control
end
end TopologyByExample.InjectiveGroup
