/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.BellamyPower.Curves
public import TopologyByExample.Theorems.BellamyPower.Projection
public import TopologyByExample.Theorems.BellamyPower.Connected
import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# The tower embeds into three-space

Use the real and imaginary parts of the coordinates. For perturbations
by these functions begin with maps determined by finite prefixes and
differentiable along their parametrizations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

/-- Three real coordinates with the maximum norm. -/
abbrev Three := Fin 3 → ℝ

private def part (b : Bool) : ℂ →L[ℝ] ℝ := if b then Complex.reCLM else Complex.imCLM

private def reading (i : ℕ × Bool) : C(Tower, ℝ) :=
  ⟨fun z ↦ part i.2 (values z.val i.1), (part i.2).continuous.comp
    (continuous_subtypeVal.comp ((continuous_apply _).comp continuous_subtypeVal))⟩

private theorem readings_separate (x y : Tower) (h : ∀ i, reading i x = reading i y) : x = y :=
  Subtype.ext (funext fun i ↦ Subtype.ext (Complex.ext (h (i, true)) (h (i, false))))

/-- A map expressed differentiably in terms of some finite prefix. -/
def Simple (F : C(Tower, Three)) : Prop :=
  ∃ n, ∀ γ : Curve, ∃ G : ℝ → Three, ∀ t z, Realizes n γ t z →
    G t = F z ∧ DifferentiableAt ℝ G t

theorem simple_zero : Simple 0 :=
  ⟨0, fun _ ↦ ⟨fun _ ↦ 0, fun _ _ _ ↦ ⟨rfl, differentiableAt_const _⟩⟩⟩

private theorem simple_perturb (i : ℕ × Bool) (F : C(Tower, Three)) (hF : Simple F)
    (v : Three) : Simple (perturb (reading i) F v) := by
  obtain ⟨n, hn⟩ := hF
  refine ⟨max n i.1, fun γ ↦ ?_⟩
  obtain ⟨G, hG⟩ := hn γ
  refine ⟨fun t ↦ G t + part i.2 (γ i.1 t) • v, fun t z h ↦ ?_⟩
  obtain ⟨he, hd⟩ := hG t z (h.mono (le_max_left _ _))
  obtain ⟨he', hd'⟩ := h _ (le_max_right _ _)
  exact ⟨by dsimp only; rw [he, he']; rfl,
    hd.add (((part i.2).differentiableAt.comp t hd').smul_const v)⟩

private theorem simple_cover (i : ℕ × Bool) (F : C(Tower, Three)) (hF : Simple F) :
    CurveCover (reading i) F := by
  obtain ⟨n, hn⟩ := hF
  obtain ⟨Γ, hΓ⟩ := exists_curves (max n i.1)
  choose G hG using hn
  refine ⟨fun j t ↦ (part i.2 (Γ j i.1 t), G (Γ j) t), fun z ↦ ?_⟩
  obtain ⟨j, t, h⟩ := hΓ z
  obtain ⟨he, hd⟩ := hG _ t z (h.mono (le_max_left _ _))
  obtain ⟨he', hd'⟩ := h _ (le_max_right _ _)
  exact ⟨j, t, by dsimp only; rw [he, he']; rfl,
    ((part i.2).differentiableAt.comp t hd').prodMk hd⟩

/-- The tower embeds continuously and injectively into three-space. -/
theorem embed_three : ∃ F : C(Tower, Three), Injective F :=
  exists_injection (S := {F | Simple F}) readings_separate ⟨0, simple_zero⟩
    simple_cover simple_perturb (by rw [Module.finrank_pi, Fintype.card_fin]; decide)

end TopologyByExample.BellamyPower
