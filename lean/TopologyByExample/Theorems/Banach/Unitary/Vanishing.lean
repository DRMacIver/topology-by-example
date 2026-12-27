/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.InnerProductSpace.LinearMap
public import Mathlib.Analysis.Normed.Operator.LinearIsometry
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.LinearAlgebra.Span.Basic

/-!
# Vanishing coefficients on a subgroup

Vanishing at infinity of the diagonal coefficient of a single orbit
vector implies it for all pairs from the complex span of that orbit.
The subgroup need not be finitely generated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.Unitary

universe u v w z

variable {D : Type u} [Group D] {S : Subgroup D}
  {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  {π : D →* E ≃ₗᵢ[ℂ] E} {v : E}

open scoped Filter

/-- Going to infinity within the subgroup, as a filter on the whole group. -/
def away (S : Subgroup D) : Filter D := cofinite ⊓ 𝓟 (S : Set D)

theorem away_finite {F : Type*} [NormedAddCommGroup F] {f : D → F}
    (h : Tendsto f (away S) (𝓝 0)) {ε : ℝ} (hε : 0 < ε) :
    {g ∈ S | ε ≤ ‖f g‖}.Finite := by
  have he := eventually_inf_principal.mp (Metric.tendsto_nhds.mp h ε hε)
  simpa [dist_zero_right] using eventually_cofinite.mp he

theorem tendsto_away_of_finite {F : Type*} [NormedAddCommGroup F] {f : D → F}
    (h : ∀ ε : ℝ, 0 < ε → {g ∈ S | ε ≤ ‖f g‖}.Finite) :
    Tendsto f (away S) (𝓝 0) := by
  refine Metric.tendsto_nhds.mpr fun ε he ↦ eventually_inf_principal.mpr ?_
  exact eventually_cofinite.mpr (by simpa [dist_zero_right] using h ε he)

/-- Injective maps preserving the subgroup respect its cofinite filter. -/
theorem away_map {f : D → D} (hi : Injective f) (hs : ∀ g ∈ S, f g ∈ S) :
    Tendsto f (away S) (away S) :=
  tendsto_inf.mpr ⟨hi.tendsto_cofinite.mono_left inf_le_left, tendsto_principal.mpr
    (eventually_inf_principal.mpr (Eventually.of_forall hs))⟩

/-- The algebraic cyclic subspace from the subgroup. -/
def orbitSpan (S : Subgroup D) (π : D →* E ≃ₗᵢ[ℂ] E) (v : E) : Submodule ℂ E :=
  Submodule.span ℂ ((fun g ↦ π g v) '' (S : Set D))

theorem mem_orbitSpan {g : D} (hg : g ∈ S) : π g v ∈ orbitSpan S π v :=
  Submodule.subset_span ⟨g, hg, rfl⟩

theorem self_mem_orbitSpan : v ∈ orbitSpan S π v := by
  simpa using mem_orbitSpan (π := π) (v := v) S.one_mem

theorem orbitSpan_apply {g : D} (hg : g ∈ S) {x : E} (hx : x ∈ orbitSpan S π v) :
    π g x ∈ orbitSpan S π v := by
  induction hx using Submodule.span_induction with
  | mem x h =>
    obtain ⟨t, ht, rfl⟩ := h
    simpa using mem_orbitSpan (π := π) (v := v) (S.mul_mem hg ht)
  | zero => simp
  | add x y _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  | smul c x _ hx => rw [map_smul]; exact Submodule.smul_mem _ c hx

/-- The diagonal coefficient tends to zero off finite subsets of the subgroup. -/
def Vanishes (S : Subgroup D) (π : D →* E ≃ₗᵢ[ℂ] E) (v : E) : Prop :=
  Tendsto (fun g ↦ ⟪v, π g v⟫_ℂ) (away S) (𝓝 0)

theorem Vanishes.orbit_left (h : Vanishes S π v) {x : E} (hx : x ∈ orbitSpan S π v) :
    Tendsto (fun g ↦ ⟪x, π g v⟫_ℂ) (away S) (𝓝 0) := by
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨t, ht, rfl⟩ := hx
    let u (g : D) := t⁻¹ * g
    have hu : Tendsto u (away S) (away S) :=
      away_map (mul_right_injective _) (fun _ hg ↦ S.mul_mem (S.inv_mem ht) hg)
    unfold Vanishes at h
    apply (h.comp hu).congr
    intro g
    simp [u, LinearIsometryEquiv.inner_map_eq_flip]
  | zero => simp only [inner_zero_left]; exact tendsto_const_nhds
  | add x y _ _ hx hy =>
    simp only [inner_add_left]
    simpa using hx.add hy
  | smul c x _ hx =>
    simp only [inner_smul_left]
    simpa using hx.const_mul (conj c)

theorem Vanishes.pair (h : Vanishes S π v) {x y : E} (hx : x ∈ orbitSpan S π v)
    (hy : y ∈ orbitSpan S π v) :
    Tendsto (fun g ↦ ⟪x, π g y⟫_ℂ) (away S) (𝓝 0) := by
  induction hy using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨t, ht, rfl⟩ := hy
    have hu : Tendsto (fun g ↦ g * t) (away S) (away S) :=
      away_map (mul_left_injective _) (fun _ hg ↦ S.mul_mem hg ht)
    simpa [comp_def] using (h.orbit_left hx).comp hu
  | zero => simp only [map_zero, inner_zero_right]; exact tendsto_const_nhds
  | add a b _ _ ha hb =>
    simp only [map_add, inner_add_right]
    simpa using ha.add hb
  | smul c y _ hy =>
    simp only [map_smul, inner_smul_right]
    simpa using hy.const_mul c

end TopologyByExample.Banach.Unitary
