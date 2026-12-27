/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctionsNormal
public import TopologyByExample.Spaces.BingFunctionsRounding
import all TopologyByExample.Spaces.BingFunctionsHomotopy
import Mathlib.Tactic.TypeStar

/-!
# Deformations controlled by nearby rounded values

Every continuous map between two finite-range spaces deforms in the uniform
source topology into a map continuous in both uniform topologies. The
segments used here involve only nearby values of the rounded input map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A B : Type*}

open scoped unitInterval BoundedContinuousFunction

/-- The same set with the uniform topology throughout. -/
abbrev Strong (A : Type*) := {v : Index A →ᵇ ℝ // (range v).Finite}

/-- Regard a point in the uniform topology. -/
def strong (x : Space A) : Strong A := ⟨x.val, x.fin⟩

/-- Forget the uniform topology at the principal evaluations. -/
def weak : C(Strong A, Space A) where
  toFun := fun x ↦ ⟨x.val, x.property⟩
  continuous_toFun := continuous_iff_continuousAt.mpr fun _ ↦
    continuousAt_of_val continuous_subtypeVal.continuousAt

theorem continuousAt_strong {x : Space A} (hx : x ∉ range point) :
    ContinuousAt strong x := by
  apply Metric.tendsto_nhds.mpr
  intro ε he
  exact Metric.tendsto_nhds.mp (continuousAt_val hx) ε he

/-- A value obtained by interpolation after a small perturbation of the input. -/
def Nearby (f : C(Space A, Space B)) (x : Space A) (y : Space B) : Prop :=
  ∃ w : Space A, dist w.val x.val < 1 / 8 ∧
    ∃ u, y = segment u (f (roundCoord x)) (f (roundCoord w))

/-- Deformation after rounding, with uniform control of the end map. -/
theorem deform_strong (f : C(Space A, Space B)) :
    ∃ H : C(I × Strong A, Space B), (∀ x, H (0, strong x) = f (roundCoord x)) ∧
      (Continuous fun y ↦ (H (1, y)).val) ∧ ∀ t x, Nearby f x (H (t, strong x)) := by
  have : CollectionwiseNormalSpace (Strong A) := collectionwiseNormalSpace_of_paracompactSpace
  obtain ⟨H, h₀, hc, hm⟩ := flatten_all ((f.comp rounding).comp weak)
    (fun y ↦ Metric.ball y (1 / 8)) (fun _ ↦ Metric.isOpen_ball)
    (fun _ ↦ Metric.mem_ball_self (by positivity))
  refine ⟨H, fun x ↦ h₀ _, hc, fun t x ↦ ?_⟩
  obtain ⟨y, hy, u, he⟩ := hm t (strong x)
  exact ⟨weak y, (dist_comm y (strong x)).trans_lt (Metric.mem_ball.mp hy), u, he⟩

variable {f : C(Space A, Space B)}

/-- At a principal input there is only one nearby value. -/
theorem Nearby.eq_point {a : A} {y : Space B} (h : Nearby f (point a) y) :
    y = f (point a) := by
  obtain ⟨w, hw, u, he⟩ := h
  have ht : Tendsto (fun _ : Unit ↦ roundCoord w) (𝓝 ()) (𝓝 (point a)) :=
    tendsto_roundCoord (f := fun _ ↦ point a) tendsto_const_nhds (fun _ ↦ hw)
  rw [he, roundCoord_point, tendsto_nhds_unique tendsto_const_nhds ht, segment_same]


/-- A family of nearby choices respects every coordinate limit and every
uniform limit of the original map at an evaluation. -/
theorem Nearby.tendsto {Y Z : Type*} [PseudoMetricSpace Z] {l : Filter Y}
    {p : Y → Space A} {g : Y → Space B} {a : A}
    (h : ∀ y, Nearby f (p y) (g y)) (hp : Tendsto p l (𝓝 (point a)))
    (s : Space B → Z) (hs : ∀ t x y, dist (s (segment t x y)) (s y) ≤ dist (s x) (s y))
    (hf : ContinuousAt (s ∘ f) (point a)) :
    Tendsto (fun y ↦ s (g y)) l (𝓝 (s (f (point a)))) := by
  unfold Nearby at h
  choose w hw u hu using h
  have h₁ := hf.tendsto.comp (tendsto_roundCoord (g := p) hp (fun _ ↦ by simp))
  have h₂ := hf.tendsto.comp (tendsto_roundCoord hp hw)
  apply h₂.congr_dist
  have ht := h₁.dist h₂
  rw [dist_self] at ht
  apply squeeze_zero (fun _ ↦ dist_nonneg) _ ht
  intro y
  rw [hu, dist_comm]
  exact hs _ _ _

variable {Y : Type*} [TopologicalSpace Y] {p : Y → Space A} {g : Y → Space B} {a : A} {x : Y}

/-- Nearby choices are continuous in norm at evaluations where the
given map is continuous in norm. -/
theorem Nearby.continuousAt_val (h : ∀ y, Nearby f (p y) (g y))
    (hp : ContinuousAt p x) (hx : p x = point a)
    (hf : ContinuousAt (fun z ↦ (f z).val) (point a)) :
    ContinuousAt (fun z ↦ (g z).val) x := by
  have he := (show Nearby f (point a) (g x) by rw [← hx]; exact h x).eq_point
  rw [ContinuousAt, he]
  rw [ContinuousAt, hx] at hp
  exact Nearby.tendsto h hp Space.val dist_segment hf

/-- Nearby choices are continuous at principal inputs. -/
theorem Nearby.continuousAt (h : ∀ y, Nearby f (p y) (g y))
    (hp : ContinuousAt p x) (hx : p x = point a) : ContinuousAt g x := by
  by_cases hf : f (point a) ∈ range point
  · have he := (show Nearby f (point a) (g x) by rw [← hx]; exact h x).eq_point
    apply continuousAt_of_coord (he.symm ▸ hf)
    intro s
    rw [ContinuousAt, he]
    rw [ContinuousAt, hx] at hp
    exact Nearby.tendsto h hp (fun v ↦ coord v s) (fun t v w ↦ coord_segment_le t v w s)
      ((continuous_coord s).comp f.continuous).continuousAt
  exact continuousAt_of_val (Nearby.continuousAt_val h hp hx
    ((BingFunctions.continuousAt_val hf).comp f.continuous.continuousAt))

end TopologyByExample.BingFunctions
