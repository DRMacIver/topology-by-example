/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Homotopy.Lifting

/-!
# Common neighbourhoods for continuous arguments

A fixed circle-valued map admits continuous arguments on small open
neighbourhoods. Here the neighbourhood must work for all such maps at
once. A sufficient condition is that all sufficiently small loops at a
point contract in the ambient space, provided the space is locally path
connected. This follows from the covering space lifting criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Real Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Each point has a neighbourhood on which every circle-valued map
defined on the whole space admits a continuous argument. -/
@[expose] def HasLocalArguments (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U ∈ 𝓝 x, ∀ f : C(X, Circle),
    ∃ u : C(U, ℝ), ∀ z : U, Circle.exp (u z) = f z

/-- If a map sends every loop at a point to a contractible loop, then
it lifts through any surjective covering map. -/
theorem exists_lift_of_loops_homotopic_refl
    {Y E : Type*} [TopologicalSpace Y] [TopologicalSpace E]
    [PathConnectedSpace X] [LocallyPathConnectedSpace X]
    {q : E → Y} (hq : IsCoveringMap q) (hs : Surjective q)
    (f : C(X, Y)) (x : X)
    (h : ∀ p : Path x x, (p.map f.continuous).Homotopic (Path.refl (f x))) :
    ∃ u : C(X, E), ∀ z, q (u z) = f z := by
  obtain ⟨e, he⟩ := hs (f x)
  suffices ∃! u : C(X, E), u x = e ∧ q ∘ u = f by
    obtain ⟨u, ⟨-, hu⟩, -⟩ := this
    exact ⟨u, congrFun hu⟩
  apply hq.existsUnique_continuousMap_lifts_of_range_le he
  rintro _ ⟨⟨⟨p⟩⟩, rfl⟩
  refine ⟨1, (map_one _).trans ?_⟩
  exact congrArg FundamentalGroup.fromPath (Path.Homotopic.Quotient.eq.mpr (h p).symm)

/-- In a locally path connected space whose small based loops contract
in the whole space, continuous arguments exist on common neighbourhoods. -/
theorem hasLocalArguments_of_small_loops [LocallyPathConnectedSpace X]
    (h : ∀ x : X, ∃ U ∈ 𝓝 x, ∀ p : Path x x, (∀ t, p t ∈ U) → p.Homotopic (Path.refl x)) :
    HasLocalArguments X := by
  intro x
  obtain ⟨U, hu, hp⟩ := h x
  obtain ⟨V, ⟨ho, hx, hc⟩, hvu⟩ := (isOpen_isPathConnected_basis x).mem_iff.mp hu
  have := ho.locallyPathConnectedSpace
  have := isPathConnected_iff_pathConnectedSpace.mp hc
  refine ⟨V, ho.mem_nhds hx, fun f ↦ ?_⟩
  exact exists_lift_of_loops_homotopic_refl Circle.isCoveringMap_exp Circle.exp_surjective
    (f.comp (ContinuousMap.subtypeVal V)) ⟨x, hx⟩ (fun p ↦
      (hp (p.map continuous_subtypeVal) (fun t ↦ hvu (p t).property)).map f)

/-- Real arguments with the same exponential on a connected space
differ by a constant integral multiple of the period. -/
theorem exists_int_of_exp_eq [ConnectedSpace X] (u v : C(X, ℝ))
    (he : ∀ x, Circle.exp (u x) = Circle.exp (v x)) :
    ∃ n : ℤ, ∀ x, u x - v x = n * (2 * π) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨n, hn⟩ := Circle.exp_eq_exp.mp (he x)
  let g := fun y ↦ v y + (n : ℝ) * (2 * π)
  have hg : Continuous g := v.continuous.add continuous_const
  have h : Circle.exp ∘ u = Circle.exp ∘ g :=
    funext fun y ↦ (he y).trans (Circle.exp_eq_exp.mpr ⟨n, rfl⟩).symm
  have heq := Circle.isCoveringMap_exp.eq_of_comp_eq u.continuous hg h x hn
  exact ⟨n, fun y ↦ sub_eq_iff_eq_add'.mpr (congrFun heq y)⟩

/-- The only power map on the circle admitting a continuous real argument
is the zeroth power. -/
theorem eq_zero_of_exp_eq_zpow {n : ℤ} (u : C(Circle, ℝ))
    (hu : ∀ z, Circle.exp (u z) = z ^ n) : n = 0 := by
  let U : C(ℝ, ℝ) := ⟨u ∘ Circle.exp, u.continuous.comp Circle.exp.continuous⟩
  let V : C(ℝ, ℝ) := ⟨fun x ↦ (n : ℝ) * x, continuous_const.mul continuous_id⟩
  obtain ⟨k, hk⟩ := exists_int_of_exp_eq U V
    (fun x ↦ (hu _).trans (Circle.exp_intCast_mul x n).symm)
  have he : u (Circle.exp (2 * π)) - (n : ℝ) * (2 * π) =
      u (Circle.exp 0) - (n : ℝ) * 0 := (hk _).trans (hk _).symm
  rw [Circle.exp_two_pi, Circle.exp_zero, mul_zero, sub_zero] at he
  exact Int.cast_eq_zero.mp
    ((mul_eq_zero.mp (sub_eq_self.mp he)).resolve_right (mul_ne_zero two_ne_zero pi_ne_zero))

end TopologyByExample
