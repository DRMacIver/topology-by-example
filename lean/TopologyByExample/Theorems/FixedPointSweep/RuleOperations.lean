/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Rules
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Algebra of finite affine selections

Linear combinations, scalar maxima and minima, and norms for the
maximum metric are given by finitely many affine formulas.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Rules

variable {X Y Z : Type*} [AddCommGroup X] [Module ℝ X]
  [AddCommGroup Y] [Module ℝ Y] [AddCommGroup Z] [Module ℝ Z]
  {S U : Set X} {T : Set Y} {f : X → Y} {g : X → Z}

theorem plus {g : X → Y} (hf : Rules S f) (hg : Rules S g) :
    Rules S (fun x ↦ f x + g x) :=
  (linear univ (LinearMap.fst ℝ Y Y + LinearMap.snd ℝ Y Y)).after (hf.pair hg)

theorem sub {g : X → Y} (hf : Rules S f) (hg : Rules S g) :
    Rules S (fun x ↦ f x - g x) :=
  (linear univ (LinearMap.fst ℝ Y Y - LinearMap.snd ℝ Y Y)).after (hf.pair hg)

theorem mul (c : ℝ) (hf : Rules S f) :
    Rules S (fun x ↦ c • f x) := (linear univ (c • LinearMap.id : Y →ₗ[ℝ] Y)).after hf

theorem scale {s : X → ℝ} (hs : Rules S s) (v : Y) : Rules S (fun x ↦ s x • v) :=
  (linear univ ((LinearMap.id : ℝ →ₗ[ℝ] ℝ).smulRight v)).after hs

theorem maximum {s t : X → ℝ} (hs : Rules S s) (ht : Rules S t) :
    Rules S (fun x ↦ max (s x) (t x)) :=
  hs.either ht fun _ _ ↦ max_choice _ _

theorem minimum {s t : X → ℝ} (hs : Rules S s) (ht : Rules S t) :
    Rules S (fun x ↦ min (s x) (t x)) :=
  hs.either ht fun _ _ ↦ min_choice _ _

theorem abs {s : X → ℝ} (hs : Rules S s) : Rules S (fun x ↦ |s x|) := by
  have hn : Rules S (fun x ↦ -s x) := by simpa using (const S (0 : ℝ)).sub hs
  simpa only [abs_eq_max_neg] using hs.maximum hn

theorem choose_finite {ι : Type*} [Finite ι] (h : ι → X → Y) (hs : ∀ i, Rules S (h i))
    (he : ∀ x ∈ S, ∃ i, f x = h i x) : Rules S f := by
  unfold Rules at hs
  choose F hf hr using hs
  refine ⟨⋃ i, F i, finite_iUnion hf, fun x hx ↦ ?_⟩
  obtain ⟨i, e⟩ := he x hx
  obtain ⟨a, ha, eh⟩ := hr i x hx
  exact ⟨a, mem_iUnion.mpr ⟨i, ha⟩, e.trans eh⟩

theorem fst {f : X → Y × Z} (hf : Rules S f) : Rules S (fun x ↦ (f x).1) :=
  (linear univ (LinearMap.fst ℝ Y Z)).after hf

theorem snd {f : X → Y × Z} (hf : Rules S f) : Rules S (fun x ↦ (f x).2) :=
  (linear univ (LinearMap.snd ℝ Y Z)).after hf

end Rules

end TopologyByExample.FixedPointIndex.Sweep
