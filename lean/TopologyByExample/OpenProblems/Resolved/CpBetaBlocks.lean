/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactification.StoneCech

/-!
# A compactum whose pointwise function space maps onto a large cube

Use the one-point compactification of a disjoint sum of Stone–Čech
compactifications of discrete spaces. On each component extend the
arbitrary prescribed values from the principal ultrafilters and divide
by the component number plus one. These extensions piece together
continuously at infinity. The inverse rescaling followed by clipping
to the unit interval gives the required continuous surjection.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Function Topology
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Resolved.CpBeta

/-- The topological sum of the Stone–Čech components. -/
abbrev Parts (A : ℕ → Type) := Σ n, Ultrafilter (A n)

/-- The compactification with one common point at infinity. -/
abbrev Space (A : ℕ → Type) := OnePoint (Parts A)

variable (A : ℕ → Type)

private theorem component_tendsto :
    Tendsto (Sigma.fst : Parts A → ℕ) (coclosedCompact (Parts A)) atTop := by
  refine tendsto_atTop.mpr fun n ↦ ?_
  have hc : IsCompact ((Iio n).sigma fun m ↦ (univ : Set (Ultrafilter (A m)))) :=
    isCompact_sigma (finite_Iio _) fun _ _ ↦ isCompact_univ
  filter_upwards [hc.compl_mem_coclosedCompact_of_isClosed hc.isClosed] with x hx
  exact le_of_not_gt (fun h ↦ hx ⟨h, mem_univ _⟩)

private theorem realize (v : (Σ n, A n) → unitInterval) :
    ∃ f : CpSpace (Space A), ∀ (n : ℕ) (a : A n),
      ((n : ℝ) + 1) * f.val ((⟨n, pure a⟩ : Parts A) : Space A) = (v ⟨n, a⟩).val := by
  let u (n : ℕ) (a : A n) := v ⟨n, a⟩
  let F (x : Parts A) := (Ultrafilter.extend (u x.1) x.2).val / ((x.1 : ℝ) + 1)
  have hc : Continuous F := continuous_sigma fun n ↦
    (continuous_subtypeVal.comp (continuous_ultrafilter_extend (u n))).div_const ((n : ℝ) + 1)
  have ht : Tendsto F (coclosedCompact (Parts A)) (𝓝 0) := by
    refine squeeze_zero (fun x ↦ div_nonneg (Ultrafilter.extend (u x.1) x.2).property.1
      (by positivity)) (fun x ↦ div_le_div_of_nonneg_right
      (Ultrafilter.extend (u x.1) x.2).property.2 (by positivity))
      (tendsto_one_div_add_atTop_nhds_zero_nat.comp (component_tendsto A))
  let g := OnePoint.continuousMapMk (⟨F, hc⟩ : C(Parts A, ℝ)) 0 ht
  refine ⟨⟨g, g.continuous⟩, ?_⟩
  intro n a
  change ((n : ℝ) + 1) * ((Ultrafilter.extend (u n) (pure a)).val / ((n : ℝ) + 1)) = _
  rw [ultrafilter_extend_pure, mul_div_cancel₀ _ (by positivity)]

theorem onto : ∃ f : CpSpace (Space A) → ((Σ n, A n) → unitInterval),
    Continuous f ∧ Surjective f := by
  refine ⟨fun g x ↦ projIcc 0 1 zero_le_one (((x.1 : ℝ) + 1) *
    g.val ((⟨x.1, pure x.2⟩ : Parts A) : Space A)), ?_, ?_⟩
  · exact continuous_pi fun _ ↦ continuous_projIcc.comp
      (continuous_const.mul ((continuous_apply _).comp continuous_subtypeVal))
  · intro v
    obtain ⟨g, hg⟩ := realize A v
    refine ⟨g, ?_⟩
    funext x
    exact (congrArg (projIcc 0 1 zero_le_one) (hg x.1 x.2)).trans (projIcc_val _ _)

end TopologyByExample.OpenProblems.Resolved.CpBeta
