/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Homotopy.Lifting

/-!
# Logarithms on the mapping cone of a power map

Lift a circle-valued map on the cylinder starting from the end where it is
constant. At the other end each rotation preserving the power map changes
the logarithm by a constant, since the difference lifts a constant map.
Evaluating at a maximum shows that no such rotation increases the logarithm.
The inverse rotation gives the reverse inequality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.MonotoneLight

/-- A real lift of a circle map constant on the fibres of a power map
is itself constant on those fibres. -/
private theorem lift_power (n : ℕ) (g : C(Circle, ℝ))
    (h : ∀ z w : Circle, z ^ n = w ^ n → Circle.exp (g z) = Circle.exp (g w)) :
    ∀ z w : Circle, z ^ n = w ^ n → g z = g w := by
  obtain ⟨a, -, ha⟩ := isCompact_univ.exists_isMaxOn univ_nonempty g.continuous.continuousOn
  have le (z w : Circle) (he : z ^ n = w ^ n) : g z ≤ g w := by
    let d (t : Circle) := g (z / w * t) - g t
    have hd : Continuous d :=
      (g.continuous.comp (continuous_const.mul continuous_id)).sub g.continuous
    have hexp (t : Circle) : Circle.exp (d t) = 1 := by
      dsimp only [d]
      rw [Circle.exp_sub, div_eq_one]
      apply h
      rw [mul_pow, div_pow, he, div_self', one_mul]
    have e := Circle.isCoveringMap_exp.const_of_comp hd
      (fun s t ↦ (hexp s).trans (hexp t).symm) w a
    rw [show d w = g z - g w by simp [d]] at e
    exact sub_nonpos.mp (e.le.trans (sub_nonpos.mpr (ha (mem_univ _))))
  exact fun z w he ↦ le_antisymm (le z w he) (le w z he.symm)

/-- A circle map on the cylinder constant at the top and descending through
the `n`th power at the bottom has a real logarithm with the same identifications. -/
theorem moore_log (n : ℕ) (h : C(I × Circle, Circle))
    (ht : ∀ z, h (1, z) = h (1, 1))
    (hb : ∀ z w : Circle, z ^ n = w ^ n → h (0, z) = h (0, w)) :
    ∃ g : C(I × Circle, ℝ), (∀ x, Circle.exp (g x) = h x) ∧
      (∀ z, g (1, z) = g (1, 1)) ∧
      (∀ z w : Circle, z ^ n = w ^ n → g (0, z) = g (0, w)) := by
  let r : C(I × Circle, I × Circle) :=
    ⟨fun x ↦ (σ x.1, x.2), (unitInterval.continuous_symm.comp continuous_fst).prodMk continuous_snd⟩
  obtain ⟨a, ha⟩ := Circle.exp_surjective (h (1, 1))
  let c := ContinuousMap.const Circle a
  have h₀ (z : Circle) : h.comp r (0, z) = Circle.exp (c z) := by
    change h (σ 0, z) = Circle.exp a
    rw [unitInterval.symm_zero, ht z, ha]
  let G := Circle.isCoveringMap_exp.liftHomotopy (h.comp r) c h₀
  let g := G.comp r
  have hg (x : I × Circle) : Circle.exp (g x) = h x := by
    have e := congrFun (Circle.isCoveringMap_exp.liftHomotopy_lifts (h.comp r) c h₀) (r x)
    exact e.trans (congrArg h (Prod.ext (unitInterval.symm_symm x.1) rfl))
  refine ⟨g, hg, ?_, ?_⟩
  · have e (z : Circle) : g (1, z) = a := by
      change G (σ 1, z) = a
      rw [unitInterval.symm_one]
      exact Circle.isCoveringMap_exp.liftHomotopy_zero (h.comp r) c h₀ z
    exact fun z ↦ (e z).trans (e 1).symm
  · let b : C(Circle, ℝ) :=
      ⟨fun z ↦ g (0, z), g.continuous.comp (continuous_const.prodMk continuous_id)⟩
    exact lift_power n b fun z w he ↦ (hg _).trans ((hb z w he).trans (hg _).symm)

end TopologyByExample.MonotoneLight
