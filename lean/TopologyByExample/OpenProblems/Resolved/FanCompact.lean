/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Pointwise functions on the convergent sequence

Record the limit and subtract it from every finite coordinate. This identifies the
function space with a real factor times the null sequences in their pointwise topology.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.FanCompact

open TkachukCpVol4

/-- The one-point compactification of the discrete natural numbers is Tychonoff. -/
theorem t35 : T35Space (OnePoint ℕ) := inferInstance

/-- The convergent sequence with its limit is compact. -/
theorem compact : CompactSpace (OnePoint ℕ) := inferInstance

/-- The convergent sequence with its limit is Hausdorff. -/
theorem t2 : T2Space (OnePoint ℕ) := inferInstance

/-- The whole space is cofinal among the compact sets and tests closedness. -/
theorem kOmega : IsKOmegaSpace (OnePoint ℕ) := by
  refine ⟨⟨fun _ ↦ univ, fun _ ↦ isCompact_univ, fun L _ ↦ ⟨0, subset_univ L⟩⟩, ?_⟩
  intro F hF
  let j (x : OnePoint ℕ) : (univ : Set (OnePoint ℕ)) := ⟨x, mem_univ x⟩
  have hj : Continuous j := continuous_id.subtype_mk _
  exact (hF univ isCompact_univ).preimage hj

/-- Decompose a continuous function as its limit and the null sequence of differences.
Each coordinate in either direction depends on at most two evaluations. -/
def cpHomeomorph :
    CpSpace (OnePoint ℕ) ≃ₜ ℝ × {a : ℕ → ℝ // Tendsto a atTop (𝓝 0)} := by
  let N := {a : ℕ → ℝ // Tendsto a atTop (𝓝 0)}
  let F (f : CpSpace (OnePoint ℕ)) : ℝ × N :=
    (f.val ∞, ⟨fun n ↦ f.val n - f.val ∞, by
      have h := (OnePoint.continuous_iff_from_nat f.val).mp f.property
      simpa only [sub_self] using h.sub (tendsto_const_nhds (x := f.val ∞))⟩)
  let G (p : ℝ × N) : CpSpace (OnePoint ℕ) :=
    ⟨fun z ↦ z.elim p.1 (fun n ↦ p.2.val n + p.1), by
      apply (OnePoint.continuous_iff_from_nat _).mpr
      change Tendsto (fun n ↦ p.2.val n + p.1) atTop (𝓝 p.1)
      simpa only [zero_add] using p.2.property.add (tendsto_const_nhds (x := p.1))⟩
  refine { toFun := F
           invFun := G
           left_inv := ?_
           right_inv := ?_
           continuous_toFun := ?_
           continuous_invFun := ?_ }
  · intro f
    apply Subtype.ext
    funext z
    induction z using OnePoint.rec with
    | infty => rfl
    | coe n => exact sub_add_cancel (f.val n) (f.val ∞)
  · intro p
    refine Prod.ext rfl (Subtype.ext ?_)
    funext n
    exact add_sub_cancel_right (p.2.val n) p.1
  · have ev (z : OnePoint ℕ) : Continuous (fun f : CpSpace (OnePoint ℕ) ↦ f.val z) :=
      (continuous_apply z).comp continuous_subtypeVal
    exact (ev ∞).prodMk ((continuous_pi fun n : ℕ ↦ ((ev n).sub (ev ∞))).subtype_mk _)
  · apply Continuous.subtype_mk
    apply continuous_pi
    intro z
    induction z using OnePoint.rec with
    | infty => exact continuous_fst
    | coe n =>
      change Continuous (fun p : ℝ × N ↦ p.2.val n + p.1)
      have hv : Continuous (fun p : ℝ × N ↦ p.2.val) :=
        continuous_subtypeVal.comp continuous_snd
      exact ((continuous_apply n).comp hv).add continuous_fst

end TopologyByExample.OpenProblems.Solutions.FanCompact
