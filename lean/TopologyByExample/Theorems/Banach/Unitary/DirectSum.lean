/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Pointwise
public import Mathlib.Analysis.Normed.Lp.lpSpace

/-!
# The direct sum of isometric representations

Use arbitrary index sets and varying coefficient spaces. For every
finite exponent the strong topology on the sum detects exactly
simultaneous strong convergence of its summands.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach.Oscillation.Strong

universe u v w z

open scoped ENNReal

variable {G : Type u} [Group G] {𝕜 : Type v} [NormedField 𝕜] {ι : Type w} {E : ι → Type z}
  [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace 𝕜 (E i)]
  (p : ℝ≥0∞) [Fact (1 ≤ p)] (π : ∀ i, G →* (E i ≃ₗᵢ[𝕜] E i))

/-- Coordinate action on the ℓᵖ sum. -/
def sumApply (g : G) (x : lp E p) : lp E p :=
  ⟨fun i ↦ π i g (x i), (lp.memℓp x).norm.mono fun i ↦ ((π i g).norm_map (x i)).le⟩

omit [Fact (1 ≤ p)] in
theorem sumApply_apply (g : G) (x : lp E p) (i : ι) :
    sumApply p π g x i = π i g (x i) := rfl

/-- Each group element acts by a linear isometry of the sum. -/
def sumIso (g : G) : lp E p ≃ₗᵢ[𝕜] lp E p where
  toFun := sumApply p π g
  invFun := sumApply p π g⁻¹
  left_inv x := by ext i; simp [sumApply_apply]
  right_inv x := by ext i; simp [sumApply_apply]
  map_add' x y := by ext i; exact map_add (π i g) (x i) (y i)
  map_smul' c x := by ext i; exact map_smul (π i g) c (x i)
  norm_map' x := by
    have h0 : p ≠ 0 := (zero_lt_one.trans_le Fact.out).ne'
    exact le_antisymm (lp.norm_mono h0 fun i ↦ ((π i g).norm_map (x i)).le)
      (lp.norm_mono h0 fun i ↦ ((π i g).norm_map (x i)).ge)

/-- The ℓᵖ sum of a family of isometric representations. -/
def directSum : G →* (lp E p ≃ₗᵢ[𝕜] lp E p) where
  toFun := sumIso p π
  map_one' := by
    ext x i
    change π i 1 (x i) = x i
    simp
  map_mul' g k := by
    ext x i
    change π i (g * k) (x i) = π i g (π i k (x i))
    rw [map_mul]
    rfl

theorem directSum_apply (g : G) (x : lp E p) (i : ι) :
    directSum p π g x i = π i g (x i) := rfl

theorem directSum_single [DecidableEq ι] (g : G) (i : ι) (v : E i) :
    directSum p π g (lp.single p i v) = lp.single p i (π i g v) := by
  ext j
  rw [directSum_apply]
  by_cases h : j = i
  · subst j
    simp
  rw [lp.single_apply_ne _ _ _ h, lp.single_apply_ne _ _ _ h, map_zero]

variable {p} {α : Type*} {l : Filter α} {f : α → G} {g : G}

theorem tendsto_component (h : Tendsto (directSum p π ∘ f) l (𝓝 (directSum p π g)))
    (i : ι) : Tendsto (π i ∘ f) l (𝓝 (π i g)) := by
  classical
  refine tendsto_iff.mpr fun v ↦ ?_
  have ht := tendsto_iff.mp h (lp.single p i v)
  simp only [comp_apply, directSum_single] at ht
  exact (lp.isometry_single (E := E) (p := p) i).isEmbedding.tendsto_nhds_iff.mpr ht

theorem tendsto_directSum_iff (hp : p ≠ ∞) :
    Tendsto (directSum p π ∘ f) l (𝓝 (directSum p π g)) ↔
      ∀ i, Tendsto (π i ∘ f) l (𝓝 (π i g)) := by
  classical
  refine ⟨tendsto_component π, fun h ↦ ?_⟩
  let s := ⋃ i, range (lp.single (E := E) p i)
  have hd : Dense (Submodule.span 𝕜 s : Set (lp E p)) := by
    intro x
    apply mem_closure_of_tendsto (lp.hasSum_single hp x)
    filter_upwards with a
    exact Submodule.sum_mem _ fun i _ ↦ Submodule.subset_span (mem_iUnion.mpr ⟨i, x i, rfl⟩)
  refine tendsto_of_dense_span hd ?_
  intro x hx
  obtain ⟨i, v, rfl⟩ := mem_iUnion.mp hx
  simp only [comp_apply, directSum_single]
  exact ((lp.isometry_single (E := E) (p := p) i).continuous.tendsto _).comp
    (tendsto_iff.mp (h i) v)

theorem continuous_directSum [TopologicalSpace G] (hp : p ≠ ∞)
    (h : ∀ i, Continuous (π i)) : Continuous (directSum p π) :=
  continuous_iff_continuousAt.mpr fun g ↦
    (tendsto_directSum_iff π (f := id) hp).mpr fun i ↦ (h i).tendsto g

end TopologyByExample.Banach.Oscillation.Strong
