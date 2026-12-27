/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Procyclic
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.Homotopy.Lifting

/-!
# Killing all characters simultaneously along a path

The full scalar torus contracts inside the product of spheres. Any circle
valued function on the product therefore has a real logarithm on this
torus. If translating the argument multiplies values by a constant, the
logarithm is unchanged by that translation, by compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open scoped unitInterval

/-- A path from the identity on which every continuous character
is a loop with a closed real lift. -/
def NoWinding {G : Type} [TopologicalSpace G] [Group G] (c : G) : Prop :=
  ∃ p : I → G, Continuous p ∧ p 0 = 1 ∧ p 1 = c ∧
    ∀ χ : G →* Circle, Continuous χ → ∃ l : I → ℝ,
      Continuous l ∧ l 0 = 0 ∧ l 1 = 0 ∧ ∀ t, Circle.exp (l t) = χ (p t)

variable {G H : Type} [TopologicalSpace G] [Group G] [TopologicalSpace H] [Group H]

theorem NoWinding.map {c : G} (hc : NoWinding c) {f : G →* H} (hf : Continuous f) :
    NoWinding (f c) := by
  obtain ⟨p, hp, hp₀, hp₁, hw⟩ := hc
  exact ⟨f ∘ p, hf.comp hp, (congrArg f hp₀).trans (map_one f), congrArg f hp₁,
    fun χ hχ ↦ hw (χ.comp f) (hχ.comp hf)⟩

/-- A circle-valued map based at the identity has a continuous real lift
on the scalar torus in the countable power of three-spheres. -/
theorem log_scalars {f : Power → Circle} (hf : Continuous f) (he : f 1 = 1) :
    ∃ l : (ℕ → Circle) → ℝ, Continuous l ∧ ∀ a, Circle.exp (l a) = f (scalars a) := by
  obtain ⟨D⟩ := (fill_null (⟨rim, continuous_rim⟩ : C(Circle, Disk))).symm
  let H : C(I × (ℕ → Circle), Circle) :=
    ⟨fun x ↦ f (fun i ↦ D (x.1, x.2 i)), hf.comp (continuous_pi fun i ↦
      D.continuous.comp (continuous_fst.prodMk ((continuous_apply i).comp continuous_snd)))⟩
  have h₀ (a : ℕ → Circle) : H (0, a) = Circle.exp ((0 : C(ℕ → Circle, ℝ)) a) := by
    have e : (fun i ↦ D (0, a i)) = (1 : Power) := funext fun i ↦ D.apply_zero _
    exact (congrArg f e).trans (he.trans Circle.exp_zero.symm)
  let L := Circle.isCoveringMap_exp.liftHomotopy H 0 h₀
  refine ⟨fun a ↦ L (1, a), L.continuous.comp (continuous_const.prodMk continuous_id),
    fun a ↦ ?_⟩
  have e : (fun i ↦ D (1, a i)) = scalars a := funext fun i ↦
    (D.apply_one _).trans (fill_rim _)
  exact (congrFun (Circle.isCoveringMap_exp.liftHomotopy_lifts H 0 h₀) (1, a)).trans
    (congrArg f e)

private theorem change_log {l : (ℕ → Circle) → ℝ} (hl : Continuous l) {v : Circle}
    {d : ℕ → Circle} (h : ∀ a, Circle.exp (l (d * a)) = v * Circle.exp (l a)) :
    l d = l 1 := by
  let k := fun a ↦ l (d * a) - l a
  have hk : Continuous k := (hl.comp (continuous_const.mul continuous_id)).sub hl
  have he (a) : Circle.exp (k a) = v := by
    unfold k
    rw [Circle.exp_sub, h, mul_div_cancel_right]
  have eq (a) : l (d * a) - l a = l d - l 1 := by
    have e := Circle.isCoveringMap_exp.const_of_comp hk
      (fun x y ↦ (he x).trans (he y).symm) a 1
    simpa only [k, mul_one] using e
  obtain ⟨x, _, hx⟩ := isCompact_univ.exists_isMinOn univ_nonempty hl.continuousOn
  obtain ⟨y, _, hy⟩ := isCompact_univ.exists_isMaxOn univ_nonempty hl.continuousOn
  exact sub_eq_zero.mp (le_antisymm ((eq y).symm.le.trans
    (sub_nonpos.mpr (hy (mem_univ _)))) ((sub_nonneg.mpr (hx (mem_univ _))).trans (eq x).le))

/-- Equivariance of a map from the product provides one path of zero winding
against all characters. No homomorphism property is required of the map. -/
theorem noWinding_of_scalars {c : G} {p : Power → G} (hp : Continuous p)
    (hp₁ : p 1 = 1) (d : ℕ → Circle) (h : ∀ x, p (scalars d * x) = c * p x) :
    NoWinding c := by
  let γ := PathConnectedSpace.somePath 1 d
  have he₀ : p (scalars (γ 0)) = 1 := by rw [γ.source, map_one, hp₁]
  have he₁ : p (scalars (γ 1)) = c := by
    rw [γ.target]
    simpa only [mul_one, hp₁] using h 1
  refine ⟨_, hp.comp (continuous_scalars.comp γ.continuous), he₀, he₁, fun χ hχ ↦ ?_⟩
  have h1 : χ (p 1) = 1 := by rw [hp₁, map_one]
  obtain ⟨l, hl, el⟩ := log_scalars (hχ.comp hp) h1
  have e := change_log hl (d := d) (v := χ c) (fun a ↦ by
    rw [el, el, comp_apply, comp_apply, map_mul, h, map_mul])
  refine ⟨fun t ↦ l (γ t) - l 1, (hl.comp γ.continuous).sub continuous_const, ?_, ?_, ?_⟩
  · simp only [γ.source, sub_self]
  · simp only [γ.target, e, sub_self]
  · intro t
    rw [Circle.exp_sub, el, el, comp_apply, comp_apply, map_one, h1, div_one]
    rfl

end TopologyByExample.MaltsevCompact
