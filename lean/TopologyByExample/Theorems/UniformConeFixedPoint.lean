/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.UniformConePaths
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# The fixed-point property of uniform cones over path-free spaces

The main result is `TopologyByExample.UniformCone.fixedPointProperty`.

Let `B` be a space in which points joined by a path are equal, and let `C` be the uniform-height
cone over `B` (the apex at height `0`, the base at height `1`). Then `C` has the fixed-point
property. Let `f : C → C` be continuous with `f apex ≠ apex`, say `f apex` lies over `b₀`, and
follow the spine `γ` over `b₀`, parametrized by height. The function `D t = height (f (γ t)) - t`
is positive at `0` and nonpositive at `1`; let `t` be the least zero of `D`, so `t > 0`. On `[0, t]`
the path `f ∘ γ` avoids the apex, so its projection to `B` is a path, hence constant, equal to
`b₀`. Thus `f (γ t)` lies over `b₀` at height `t`, that is, `f (γ t) = γ t`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- The base coordinate of a cone point, with an arbitrary value `b` at the apex. -/
def baseProj (b : X) : UniformCone X → X
  | none => b
  | some p => p.1

/-- The base coordinate is continuous away from the apex. -/
theorem continuousAt_baseProj (b : X) (p : X × ConeHeight) : ContinuousAt (baseProj b) (of p) :=
  isOpenEmbedding_of.continuousAt_iff.1 continuous_fst.continuousAt

omit [TopologicalSpace X] in
/-- Heights are at most one. -/
theorem height_le_one (z : UniformCone X) : height z ≤ 1 := by
  cases z with
  | none => exact zero_le_one
  | some p => exact p.2.property.2

/-- A uniform-height cone over a space without nonconstant paths has the fixed-point
property. -/
theorem fixedPointProperty [TotallyPathDisconnectedSpace X] :
    FixedPointProperty (UniformCone X) := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases ha : f apex = apex
  · exact ⟨apex, ha⟩
  obtain ⟨⟨b₀, h₀⟩, hfa⟩ : ∃ p, f apex = of p := by
    cases h : f apex with
    | none => exact (ha h).elim
    | some p => exact ⟨p, rfl⟩
  let γ : ℝ → UniformCone X := fun s ↦ radial b₀ (projIcc 0 1 zero_le_one s)
  have hγ : Continuous γ := (continuous_radial b₀).comp continuous_projIcc
  let φ : ℝ → UniformCone X := fun s ↦ f (γ s)
  have hφ : Continuous φ := hf.comp hγ
  let D : ℝ → ℝ := fun s ↦ height (φ s) - s
  have hD : Continuous D := (continuous_height.comp hφ).sub continuous_id
  have hγ0 : γ 0 = apex := by simp [γ, radial, projIcc]
  have hφ0 : φ 0 = of (b₀, h₀) := by simp only [φ, hγ0, hfa]
  have hD0 : 0 < D 0 := by
    change 0 < height (φ 0) - 0
    rw [hφ0, height_of, sub_zero]
    exact h₀.property.1
  have hD1 : D 1 ≤ 0 := sub_nonpos.2 (height_le_one _)
  let S := {s : ℝ | 0 ≤ s ∧ D s ≤ 0}
  have hS : IsClosed S := (isClosed_le continuous_const continuous_id).inter
    (isClosed_le hD continuous_const)
  have h1S : (1 : ℝ) ∈ S := ⟨zero_le_one, hD1⟩
  have hbdd : BddBelow S := ⟨0, fun s hs ↦ hs.1⟩
  set t := sInf S with ht
  have htS : t ∈ S := hS.csInf_mem ⟨1, h1S⟩ hbdd
  have hDt : D t = 0 := by
    obtain ⟨c, hc, hDc⟩ := intermediate_value_Icc' htS.1 hD.continuousOn ⟨htS.2, hD0.le⟩
    have hcS : c ∈ S := ⟨hc.1, hDc.le⟩
    have : t ≤ c := csInf_le hbdd hcS
    rw [le_antisymm hc.2 this] at hDc
    exact hDc
  have ht0 : 0 < t := by
    rcases htS.1.lt_or_eq with h | h
    · exact h
    · rw [← h] at hDt
      exact absurd hDt hD0.ne'
  have ht1 : t ≤ 1 := csInf_le hbdd h1S
  have hpos : ∀ s ∈ Icc 0 t, 0 < height (φ s) := by
    intro s hs
    rcases hs.2.lt_or_eq with h | h
    · have hsS : s ∉ S := notMem_of_lt_csInf h hbdd
      have : 0 < D s := by
        by_contra h'
        exact hsS ⟨hs.1, not_lt.1 h'⟩
      simp only [D] at this
      linarith [hs.1]
    · rw [h]
      have : height (φ t) = t := by
        simp only [D] at hDt
        linarith
      rw [this]
      exact ht0
  have hne : ∀ s ∈ Icc 0 t, ∃ p, φ s = of p := by
    intro s hs
    have := hpos s hs
    cases h : φ s with
    | none =>
      rw [h] at this
      exact absurd this (lt_irrefl _)
    | some p => exact ⟨p, rfl⟩
  have hcont : ContinuousOn (fun s ↦ baseProj b₀ (φ s)) (Icc 0 t) := by
    intro s hs
    obtain ⟨p, hp⟩ := hne s hs
    refine ContinuousAt.continuousWithinAt ?_
    exact ContinuousAt.comp (f := φ) (hp ▸ continuousAt_baseProj b₀ p) hφ.continuousAt
  have hconst : baseProj b₀ (φ t) = baseProj b₀ (φ 0) := by
    let c : unitInterval → X := fun u ↦ baseProj b₀ (φ (t * u))
    have hc : Continuous c := hcont.comp_continuous (continuous_const.mul continuous_subtypeVal)
      fun u ↦ ⟨mul_nonneg ht0.le u.property.1, mul_le_of_le_one_right ht0.le u.property.2⟩
    have hj : Joined (baseProj b₀ (φ 0)) (baseProj b₀ (φ t)) :=
      ⟨⟨⟨c, hc⟩, by simp [c], by simp [c]⟩⟩
    exact (TotallyPathDisconnectedSpace.eq_of_joined _ _ hj).symm
  obtain ⟨⟨b, h⟩, hp⟩ := hne t ⟨ht0.le, le_rfl⟩
  have hb : b = b₀ := by
    have := hconst
    rw [hp, hφ0] at this
    exact this
  have hh : h.val = t := by
    have : height (φ t) = t := by
      simp only [D] at hDt
      linarith
    rw [hp] at this
    exact this
  refine ⟨γ t, ?_⟩
  have hγt : γ t = of (b₀, h) := by
    have : h = ⟨t, ht0, ht1⟩ := Subtype.ext hh
    rw [this]
    simp only [γ, radial, projIcc_of_mem zero_le_one ⟨ht0.le, ht1⟩]
    exact dite_eq_left ht0
  change φ t = γ t
  rw [hp, hγt, hb]

end TopologyByExample.UniformCone
