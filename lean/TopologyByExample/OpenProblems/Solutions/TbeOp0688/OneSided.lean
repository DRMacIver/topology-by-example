/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.SorgenfreyLine
public import Mathlib.Order.Filter.Ultrafilter.Defs

/-!
# The two real orientations of a free ultrafilter on the Sorgenfrey line

If an ultrafilter on `ℝ` contains no singleton and converges in the usual topology to `a`, then
exactly one of `t` and `-t` converges in the Sorgenfrey line along it (to `a`, respectively
`-a`). This is a helper for TBE-OP-0688.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology
open TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0688

private theorem lift_iff {F : Filter ℝ} [F.NeBot] (g : ℝ → ℝ) {a : ℝ}
    (ha : Tendsto g F (𝓝 a)) (b : SorgenfreyLine) :
    Tendsto (fun x => toReal.symm (g x)) F (𝓝 b) ↔
      toReal b = a ∧ ∀ᶠ x in F, a ≤ g x := by
  rw [nhds_eq_comap, tendsto_comap_iff]
  simp only [Function.comp_def, RingEquiv.apply_symm_apply, nhdsWithin, tendsto_inf,
    tendsto_principal, mem_Ici]
  constructor
  · rintro ⟨hb, hF⟩
    obtain rfl := tendsto_nhds_unique ha hb
    exact ⟨rfl, hF⟩
  · rintro ⟨he, hF⟩
    rw [he]
    exact ⟨ha, hF⟩

/-- Of the increasing and decreasing real parametrizations of the Sorgenfrey line,
exactly one converges along a free ultrafilter having a usual real limit. -/
theorem one_sided (F : Ultrafilter ℝ) (a : ℝ) (ha : (F : Filter ℝ) ≤ 𝓝 a)
    (hfree : ∀ x : ℝ, ({x}ᶜ : Set ℝ) ∈ (F : Filter ℝ)) :
    (Tendsto (fun x : ℝ => toReal.symm x) F (𝓝 (toReal.symm a)) ∧
      ∀ z : SorgenfreyLine, ¬ Tendsto (fun x : ℝ => toReal.symm (-x)) F (𝓝 z)) ∨
    (Tendsto (fun x : ℝ => toReal.symm (-x)) F (𝓝 (toReal.symm (-a))) ∧
      ∀ z : SorgenfreyLine, ¬ Tendsto (fun x : ℝ => toReal.symm x) F (𝓝 z)) := by
  have h₁ : Tendsto (fun x : ℝ => x) F (𝓝 a) := tendsto_id'.mpr ha
  have h₂ : Tendsto (fun x : ℝ => -x) F (𝓝 (-a)) := h₁.neg
  have hn : ∀ᶠ x in (F : Filter ℝ), x ≠ a := hfree a
  rcases F.mem_or_compl_mem (Ici a) with hp | hm
  · refine .inl ⟨(lift_iff _ h₁ _).mpr ⟨by simp, hp⟩, ?_⟩
    intro z hz
    have hl := ((lift_iff _ h₂ z).mp hz).2
    have hr : ∀ᶠ x in (F : Filter ℝ), a ≤ x := hp
    obtain ⟨x, hx, hx', hx''⟩ := (hn.and (hr.and hl)).exists
    exact hx (hx'.antisymm' (neg_le_neg_iff.mp hx''))
  · have hn' : ∀ᶠ x in (F : Filter ℝ), x < a := by
      filter_upwards [show (Ici a)ᶜ ∈ (F : Filter ℝ) from hm] with x hx
      exact lt_of_not_ge hx
    refine .inr ⟨(lift_iff _ h₂ _).mpr ⟨by simp, hn'.mono fun x hx => neg_le_neg hx.le⟩, ?_⟩
    intro z hz
    have hl := ((lift_iff _ h₁ z).mp hz).2
    obtain ⟨x, hx, hx'⟩ := (hn'.and hl).exists
    exact hx.not_ge hx'

end TopologyByExample.OpenProblems.Solutions.TbeOp0688
