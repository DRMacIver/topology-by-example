/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Asplund.UniformSeparator
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Analysis.Normed.Operator.LinearIsometry

/-!
# Separating identity neighborhoods by translates of one function

Use the sup norm on bounded continuous functions. A bounded right
uniformly continuous function has a continuous orbit under left
translation, even when the full translation action is discontinuous.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Markov

universe u v w z

variable {G : Type u} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

open scoped BoundedContinuousFunction Uniformity

/-- Left translation as a linear isometry. -/
def translate (g : G) : (G →ᵇ ℝ) ≃ₗᵢ[ℝ] (G →ᵇ ℝ) where
  toFun f := f.compContinuous ⟨fun x ↦ g⁻¹ * x, continuous_const.mul continuous_id⟩
  invFun f := f.compContinuous ⟨fun x ↦ g * x, continuous_const.mul continuous_id⟩
  left_inv f := by ext; simp
  right_inv f := by ext; simp
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  norm_map' f := by
    let h : C(G, G) := ⟨fun x ↦ g⁻¹ * x, continuous_const.mul continuous_id⟩
    let k : C(G, G) := ⟨fun x ↦ g * x, continuous_const.mul continuous_id⟩
    have hid : (f.compContinuous h).compContinuous k = f := by ext; simp [h, k]
    apply le_antisymm (f.norm_compContinuous_le h)
    simpa only [hid] using (f.compContinuous h).norm_compContinuous_le k

/-- The representation on bounded continuous functions by left translations. -/
def regular (G : Type u) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] :
    G →* ((G →ᵇ ℝ) ≃ₗᵢ[ℝ] (G →ᵇ ℝ)) where
  toFun := translate
  map_one' := by
    ext f x
    change f ((1 : G)⁻¹ * x) = f x
    simp
  map_mul' g h := by
    ext f x
    change f ((g * h)⁻¹ * x) = f (h⁻¹ * (g⁻¹ * x))
    simp [mul_assoc]

theorem continuous_orbit (f : G →ᵇ ℝ)
    (hf : @UniformContinuous G ℝ (IsTopologicalGroup.rightUniformSpace G) _ f) :
    Continuous fun g ↦ regular G g f := by
  refine continuous_iff_continuousAt.mpr fun g ↦ Metric.tendsto_nhds.mpr fun ε he ↦ ?_
  obtain ⟨U, hu, h⟩ := mem_comap.mp (hf (Metric.dist_mem_uniformity (half_pos he)))
  have hc : Tendsto (fun y : G ↦ g⁻¹ * y) (𝓝 g) (𝓝 1) := by
    have hm : Tendsto (fun y : G ↦ g⁻¹ * y) (𝓝 g) (𝓝 (g⁻¹ * g)) :=
      (continuous_const.mul continuous_id).tendsto g
    rwa [inv_mul_cancel] at hm
  filter_upwards [hc hu] with y hy
  refine lt_of_le_of_lt (BoundedContinuousFunction.dist_le (half_pos he).le |>.mpr ?_)
    (half_lt_self he)
  intro x
  apply le_of_lt
  apply h (a := (y⁻¹ * x, g⁻¹ * x))
  change g⁻¹ * x * (y⁻¹ * x)⁻¹ ∈ U
  simpa [← mul_assoc] using (show g⁻¹ * y ∈ U from hy)

/-- A continuous orbit map to a Banach space detecting the given neighborhood. -/
theorem exists_separating_orbit {V : Set G} (hV : V ∈ 𝓝 1) :
    ∃ f : G →ᵇ ℝ, Continuous (fun g ↦ regular G g f) ∧
      ∀ g : G, dist (regular G g f) f < 1 → g ∈ V := by
  let u := IsTopologicalGroup.rightUniformSpace G
  let E : Set (G × G) := {p | p.2 * p.1⁻¹ ∈ V}
  have hE : E ∈ @uniformity G u := mem_comap.mpr ⟨V, hV, subset_rfl⟩
  obtain ⟨f, hf, hb, h₀, h₁⟩ := @exists_uniform_separator G u E hE {1} (singleton_nonempty _)
  let b := BoundedContinuousFunction.mkOfBound ⟨f, hf.continuous⟩ 1 (by
    intro x y
    change dist (f x) (f y) ≤ 1
    rw [Real.dist_eq, abs_le]
    constructor <;> linarith [(hb x).1, (hb x).2, (hb y).1, (hb y).2])
  refine ⟨b, continuous_orbit b hf, fun g hg ↦ ?_⟩
  by_contra hn
  have hd := lt_of_le_of_lt (BoundedContinuousFunction.dist_coe_le_dist g) hg
  change dist (f (g⁻¹ * g)) (f g) < 1 at hd
  have hfg : f g = 1 := h₁ g (by simpa [E] using hn)
  simp [hfg, h₀ 1 (by simp)] at hd

end TopologyByExample.Banach.Markov
