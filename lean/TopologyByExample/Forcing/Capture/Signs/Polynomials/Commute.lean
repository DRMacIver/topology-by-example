/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Diffuse
import Mathlib.Analysis.Normed.Group.Tannery

/-!
# Evaluation commutes with transfer

The dominant atoms evaluate correctly by dominated convergence. Consequently
sign agreement on each output monomial and a single diffuse residual field
suffice to evaluate an arbitrary bounded field.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter Topology
variable {α ι κ : Type*} {D : Filter α} {σ : α → Finset κ → Finset ι}
  {F : α → Series ι} {G : Series κ} {d : ℕ} {C : ℝ} {z : ι → Bool} {z' : κ → Bool}

theorem Agrees.transfer (h : Agrees D σ G z z') (hs : Separates D σ) (hg : Weight G d C) :
    Tendsto (fun a ↦ value (atomic (σ a) G) z) D (𝓝 (value G z')) := by
  classical
  let f (a : α) := (Active (σ a) G).indicator (fun m ↦ G m * char (σ a m) z)
  have hf (m : Finset κ) : Tendsto (fun a ↦ f a m) D (𝓝 (G m * char m z')) := by
    refine tendsto_const_nhds.congr' ?_
    by_cases hm : G m ≠ 0
    · filter_upwards [hg.eventually_active hs hm, h m hm] with a ha hh
      simp [f, ha, hh]
    simp only [not_not] at hm
    exact .of_forall fun a ↦ by simp [f, Set.indicator, hm]
  have hh : ∀ᶠ a in D, ∀ m, ‖f a m‖ ≤ |G m| := by
    refine .of_forall fun a m ↦ ?_
    by_cases h : m ∈ Active (σ a) G <;> simp [f, h, abs_mul, abs_nonneg]
  have ht := tendsto_tsum_of_dominated_convergence (f := f)
    (g := fun m ↦ G m * char m z') hg.summable hf hh
  simp only [value_atomic]
  exact ht

theorem Projects.commutes [D.NeBot] (h : Projects D σ F G) (hs : Separates D σ)
    (ht : Tight D σ F) (hw : ∀ᶠ a in D, Weight (F a) d C)
    (ha : Agrees D σ G z z')
    (hr : let R := fun a ↦ residue (σ a) (F a) G
      (∀ᶠ a in D, Weight (R a) d (C + C)) → Diffuse D R →
      ∀ ε > 0, ∀ᶠ a in D, |value (R a) z| < ε) :
    Tendsto (fun a ↦ value (F a) z) D (𝓝 (value G z')) := by
  have hg := h.weight hs hw
  have he := hr (hw.mono fun a hh ↦ hh.sub (hg.atomic _)) (h.diffuse hs ht hg)
  have hz : Tendsto (fun a ↦ value (residue (σ a) (F a) G) z) D (𝓝 0) := by
    rw [Metric.tendsto_nhds]
    simpa only [Real.dist_eq, sub_zero] using he
  have hh := hz.add (ha.transfer hs hg)
  rw [zero_add] at hh
  refine hh.congr' ?_
  filter_upwards [hw] with a hf
  unfold residue
  rw [hf.value_sub (hg.atomic _), sub_add_cancel]

end Walsh

end TopologyByExample.Forcing.CaptureSmall
