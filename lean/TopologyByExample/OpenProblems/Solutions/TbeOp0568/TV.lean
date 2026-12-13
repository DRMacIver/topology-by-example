/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.Levels
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Real

/-!
# Measurability of variation

Finite cylinder sums and their bounded supremum are measurable on pairs
of measurable families of codes.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open MeasureTheory

theorem tvk_nonneg (k : ℕ) (μ ν : CantorProbMeasure) : 0 ≤ tvk k μ ν :=
  Finset.sum_nonneg fun _ _ => abs_nonneg _

theorem tv_nonneg (μ ν : CantorProbMeasure) : 0 ≤ tv μ ν :=
  (tvk_nonneg 0 μ ν).trans (tvk_le 0 μ ν)

variable {Ω : Type} [MeasurableSpace Ω] {f g : Ω → CantorProbMeasure}

theorem measurable_tvk (k : ℕ) (hf : ∀ s, Measurable (fun x => (f x).val s))
    (hg : ∀ s, Measurable (fun x => (g x).val s)) :
    Measurable (fun x => tvk k (f x) (g x)) :=
  Finset.measurable_fun_sum _ fun s _ =>
    continuous_abs.measurable.comp ((hf (List.ofFn s)).sub (hg (List.ofFn s)))

theorem measurable_tv (hf : ∀ s, Measurable (fun x => (f x).val s))
    (hg : ∀ s, Measurable (fun x => (g x).val s)) :
    Measurable (fun x => tv (f x) (g x)) := by
  unfold tv
  exact .iSup fun k => measurable_tvk k hf hg

end TopologyByExample.OpenProblems.Solutions.TbeOp0568
