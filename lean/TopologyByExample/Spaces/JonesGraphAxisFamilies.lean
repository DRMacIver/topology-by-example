/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphAxes

/-!
# Continuous families of increasing coordinate changes

Composition and inversion preserve joint continuity of evaluation
and of the derivative. Strict monotonicity lets us test the inverse
using ordinary evaluation at fixed endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace AxisMap

variable {P : Type} [TopologicalSpace P]

/-- Joint continuity of both evaluation and its first derivative. -/
structure Varies (f : P → AxisMap) : Prop where
  eval : Continuous (fun z : P × ℝ ↦ f z.1 z.2)
  deriv : Continuous (fun z : P × ℝ ↦ (f z.1).slope z.2)

namespace Varies

variable {f g : P → AxisMap}

theorem const (h : AxisMap) : Varies (fun _ : P ↦ h) :=
  ⟨h.continuous.comp continuous_snd, h.continuous_slope.comp continuous_snd⟩

theorem apply {Z : Type} [TopologicalSpace Z] (hf : Varies f) {p : Z → P} {x : Z → ℝ}
    (hp : Continuous p) (hx : Continuous x) : Continuous fun z ↦ f (p z) (x z) :=
  hf.eval.comp (hp.prodMk hx)

theorem trans (hf : Varies f) (hg : Varies g) : Varies (fun p ↦ (f p).trans (g p)) :=
  ⟨hg.apply continuous_fst hf.eval, (hg.deriv.comp (continuous_fst.prodMk hf.eval)).mul hf.deriv⟩

theorem inverse_eval (hf : Varies f) :
    Continuous (fun z : P × ℝ ↦ (f z.1).symm z.2) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ tendsto_order.mpr ⟨?_, ?_⟩
  · intro a ha
    have ho : IsOpen {w : P × ℝ | f w.1 a < w.2} :=
      isOpen_lt (hf.apply continuous_fst continuous_const) continuous_snd
    have hz : f z.1 a < z.2 := by simpa using (f z.1).strictMono ha
    filter_upwards [ho.mem_nhds hz] with w hw
    exact (f w.1).strictMono.lt_iff_lt.mp (by simpa using (show f w.1 a < w.2 from hw))
  intro a ha
  have ho : IsOpen {w : P × ℝ | w.2 < f w.1 a} :=
    isOpen_lt continuous_snd (hf.apply continuous_fst continuous_const)
  have hz : z.2 < f z.1 a := by simpa using (f z.1).strictMono ha
  filter_upwards [ho.mem_nhds hz] with w hw
  exact (f w.1).strictMono.lt_iff_lt.mp (by simpa using (show w.2 < f w.1 a from hw))

theorem symm (hf : Varies f) : Varies (fun p ↦ (f p).symm) :=
  ⟨hf.inverse_eval, (hf.deriv.comp (continuous_fst.prodMk hf.inverse_eval)).inv₀
    (fun z ↦ ((f z.1).positive _).ne')⟩

end Varies

end AxisMap

end TopologyByExample.JonesGraph
