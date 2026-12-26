/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumAxes
import Mathlib.Topology.Order.ProjIcc

/-!
# Characteristic maps for the cylinder joining the two summands

Use a pointed parametrisation of the boundary sphere and a linear
parametrisation of the interval. The remaining one-cell of the cylinder
runs in the distinguished direction between its two ends.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.CWConnectedSum

open CWComplexes CWManifolds

/-- A disk parametrisation of a sphere, taking the boundary to the
distinguished point. -/
structure SphereCell {X : Type} [TopologicalSpace X] (n : ℕ) (p : X) where
  /-- The characteristic map, extended arbitrarily off the disk. -/
  param : (Fin n → ℝ) → X
  /-- Continuity on the disk. -/
  cont : ContinuousOn param (closedBall 0 1)
  /-- The interior is in bijection with the complement of the point. -/
  bij : BijOn param (ball 0 1) {p}ᶜ
  /-- Boundary values. -/
  bdry : ∀ {v}, v ∈ sphere 0 1 → param v = p

/-- The standard sphere with a vertex at the south pole. -/
def standardCell (n : ℕ) : SphereCell n (euclSphereSouthPole n) where
  param := euclSphereCellMap n
  cont := continuousOn_euclSphereCellMap n
  bij := (euclSphereCellPartialEquiv n).bijOn
  bdry := euclSphereCellMap_eq_southPole_of_mem_sphere

/-- Use homogeneity to place the vertex at any chosen point of a copy of the sphere. -/
def sphereCell {X : Type} [TopologicalSpace X] {n : ℕ} (e : X ≃ₜ EuclSphere n) (p : X) :
    SphereCell n p := by
  let h := (euclSphere_homogeneous n).out (euclSphereSouthPole n) (e p)
  let f := h.choose.trans e.symm
  let g := standardCell n
  have hp : f (euclSphereSouthPole n) = p :=
    (congrArg e.symm h.choose_spec).trans (e.symm_apply_apply _)
  refine ⟨f ∘ g.param, f.continuous.comp_continuousOn g.cont, ⟨?_, ?_, ?_⟩, ?_⟩
  · intro v hv he
    exact g.bij.mapsTo hv (f.injective ((show f _ = p from he).trans hp.symm))
  · intro v hv w hw he
    exact g.bij.injOn hv hw (f.injective he)
  · intro x hx
    have hn : f.symm x ≠ euclSphereSouthPole n :=
      fun he ↦ hx ((f.symm_apply_eq.mp he).trans hp)
    obtain ⟨v, hv, he⟩ := g.bij.surjOn hn
    exact ⟨v, hv, (congrArg f he).trans (f.apply_symm_apply _)⟩
  · exact fun hv ↦ (congrArg f (g.bdry hv)).trans hp

/-- The interval coordinate on a one-cell. -/
def time (v : Fin 1 → ℝ) : I := projIcc 0 1 zero_le_one ((v 0 + 1) / 2)

/-- Continuity of the interval coordinate. -/
theorem continuous_time : Continuous time :=
  continuous_projIcc.comp (((continuous_apply 0).add continuous_const).div_const _)

private theorem interval (v : Fin 1 → ℝ) : v ∈ ball 0 1 ↔ -1 < v 0 ∧ v 0 < 1 := by
  simp only [mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one, Real.norm_eq_abs,
    abs_lt, Fin.forall_fin_one]

private theorem time_val {v : Fin 1 → ℝ} (hv : v ∈ ball 0 1) :
    (time v : ℝ) = (v 0 + 1) / 2 := by
  obtain ⟨a, b⟩ := (interval v).mp hv
  have h : (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1 := by constructor <;> linarith
  exact congrArg Subtype.val (projIcc_of_mem zero_le_one h)

/-- The interior of the one-cell has neither endpoint as a value. -/
theorem time_interior {v : Fin 1 → ℝ} (hv : v ∈ ball 0 1) : time v ≠ 0 ∧ time v ≠ 1 := by
  obtain ⟨a, b⟩ := (interval v).mp hv
  have ht := time_val hv
  exact ⟨unitInterval.coe_ne_zero.mp (by linarith), unitInterval.coe_ne_one.mp (by linarith)⟩

/-- Parametrisation is one-to-one on the interior. -/
theorem time_inj : InjOn time (ball 0 1) := by
  intro v hv w hw he
  have h := (time_val hv).symm.trans ((congrArg Subtype.val he).trans (time_val hw))
  funext j
  rw [Subsingleton.elim j 0]
  linarith

/-- Each interior time has an interior parameter. -/
theorem time_onto {t : I} (h₀ : t ≠ 0) (h₁ : t ≠ 1) :
    ∃ v, v ∈ ball 0 1 ∧ time v = t := by
  have h := t.property.1.lt_of_ne (unitInterval.coe_ne_zero.mpr h₀).symm
  have k := t.property.2.lt_of_ne (unitInterval.coe_ne_one.mpr h₁)
  let v : Fin 1 → ℝ := fun _ ↦ 2 * (t : ℝ) - 1
  have hv : v ∈ ball 0 1 := by
    rw [interval]
    dsimp [v]
    constructor <;> linarith
  refine ⟨v, hv, Subtype.ext ((time_val hv).trans ?_)⟩
  dsimp [v]
  ring

/-- The two boundary points of the one-cell have endpoint values. -/
theorem time_boundary {v : Fin 1 → ℝ} (hv : v ∈ sphere 0 1) :
    time v = 0 ∨ time v = 1 := by
  have h : ¬(v ∈ ball 0 1) := fun h ↦ (mem_ball.mp h).ne (mem_sphere.mp hv)
  rw [interval] at h
  by_cases hl : v 0 ≤ -1
  · exact Or.inl (projIcc_of_le_left zero_le_one (by linarith : (v 0 + 1) / 2 ≤ 0))
  · have hr := not_lt.mp (fun h' ↦ h ⟨not_le.mp hl, h'⟩)
    exact Or.inr (projIcc_of_right_le zero_le_one (by linarith : 1 ≤ (v 0 + 1) / 2))

variable {p : Boundary 4} (c : SphereCell 3 p)

/-- The four-cell of the cylinder, before applying the attaching maps at the ends. -/
def tubeParam (v : Fin 4 → ℝ) : Boundary 4 × I :=
  (c.param (splitDisk 1 3 v).2, time (splitDisk 1 3 v).1)

/-- The characteristic parametrisation of the cylinder is continuous on the closed disk. -/
theorem continuousOn_tubeParam : ContinuousOn (tubeParam c) (closedBall 0 1) := by
  have hc := (splitDisk 1 3).continuous
  exact (c.cont.comp hc.snd.continuousOn fun v h ↦ ((split_closed 1 3 v).mp h).2).prodMk
    (continuous_time.comp hc.fst).continuousOn

/-- The open four-cell stays off the ends and the distinguished direction. -/
theorem tubeParam_open {v : Fin 4 → ℝ} (hv : v ∈ ball 0 1) :
    (tubeParam c v).1 ≠ p ∧ (tubeParam c v).2 ≠ 0 ∧ (tubeParam c v).2 ≠ 1 := by
  obtain ⟨h, k⟩ := (split_ball 1 3 v).mp hv
  exact ⟨c.bij.mapsTo k, time_interior h⟩

/-- The open four-cell maps into the cylinder injectively. -/
theorem tubeParam_inj : InjOn (tubeParam c) (ball 0 1) := by
  intro v hv w hw he
  obtain ⟨h, k⟩ := (split_ball 1 3 v).mp hv
  obtain ⟨h', k'⟩ := (split_ball 1 3 w).mp hw
  exact (splitDisk 1 3).injective
    (Prod.ext (time_inj h h' (congrArg Prod.snd he)) (c.bij.injOn k k' (congrArg Prod.fst he)))

/-- The open four-cell covers the open cylinder off the distinguished direction. -/
theorem tubeParam_onto {u : Boundary 4} {t : I} (hu : u ≠ p) (h₀ : t ≠ 0) (h₁ : t ≠ 1) :
    ∃ v, v ∈ ball 0 1 ∧ tubeParam c v = (u, t) := by
  obtain ⟨x, hx, rfl⟩ := time_onto h₀ h₁
  obtain ⟨y, hy, rfl⟩ := c.bij.surjOn hu
  refine ⟨(splitDisk 1 3).symm (x, y), ?_, ?_⟩
  · rw [split_ball 1 3, IsometryEquiv.apply_symm_apply]
    exact ⟨hx, hy⟩
  · rw [tubeParam, IsometryEquiv.apply_symm_apply]

/-- Boundary points go to the distinguished direction or one of the ends. -/
theorem tubeParam_boundary {v : Fin 4 → ℝ} (hv : v ∈ sphere 0 1) :
    (tubeParam c v).1 = p ∨ (tubeParam c v).2 = 0 ∨ (tubeParam c v).2 = 1 :=
  (split_sphere 1 3 hv).symm.imp c.bdry time_boundary

end TopologyByExample.CWConnectedSum
