/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0223.Cuts

/-!
# Limits of functions passing the finite cut tests

Functions whose tests contain a fixed point lie in a common bounded product. When the
errors tend to zero, the interval estimate implies continuity of each pointwise limit.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open TopologyByExample.CpOrdinal TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0223

variable {K X : Type} [CompleteLinearOrder K] [TopologicalSpace K] [OrderTopology K]
  [TopologicalSpace X]

private theorem continuous_limit {l : Filter ℕ} [l.NeBot] {f h : K → ℝ}
    (hf : Continuous f) (g : ℕ → K → ℝ) (ε : ℕ → ℝ) (hε : Tendsto ε l (𝓝 0))
    (hc : ∀ n, Controlled f (g n) (ε n)) (ht : Tendsto g l (𝓝 h)) : Continuous h := by
  rw [continuous_iff_continuousAt]
  intro x
  apply Metric.tendsto_nhds.mpr
  intro δ hδ
  let U := {u | |f u - f x| < δ / 4}
  have hu : U ∈ 𝓝 x := by
    have hm := (hf.tendsto x).eventually (Metric.ball_mem_nhds _ (show 0 < δ / 4 by positivity))
    simpa only [U, Metric.mem_ball, Real.dist_eq, eventually_iff] using hm
  filter_upwards [ordConnectedComponent_mem_nhds.mpr hu] with y hy
  have hw : Tendsto (fun n => |g n x - g n y|) l (𝓝 |h x - h y|) :=
    ((tendsto_pi_nhds.mp ht x).sub (tendsto_pi_nhds.mp ht y)).abs
  have hb : |h x - h y| ≤ δ / 2 + 4 * 0 := by
    apply le_of_tendsto_of_tendsto hw
      (tendsto_const_nhds.add (tendsto_const_nhds.mul hε))
    refine Eventually.of_forall fun n => ?_
    obtain ⟨u, hu', v, hv', h⟩ := hc n x y
    have h₁ := abs_lt.mp (show |f u - f x| < δ / 4 from mem_ordConnectedComponent.mp hy hu')
    have h₂ := abs_lt.mp (show |f v - f x| < δ / 4 from mem_ordConnectedComponent.mp hy hv')
    have h₃ : |f u - f v| ≤ δ / 2 := abs_le.mpr ⟨by linarith, by linarith⟩
    exact h.trans (add_le_add_left h₃ _)
  rw [Real.dist_eq, abs_sub_comm]
  linarith

private theorem uniform_bound {f : K → ℝ} (hf : Continuous f) :
    ∃ M : ℝ, ∀ (g : K → ℝ) (ε : ℝ), ε ≤ 1 → |f ⊥ - g ⊥| < ε →
      Controlled f g ε → ∀ x, g x ∈ Icc (-M) M := by
  obtain ⟨M, hM⟩ := isCompact_univ.bddAbove_image hf.abs.continuousOn
  have hb (x : K) : -M ≤ f x ∧ f x ≤ M := abs_le.mp (hM (mem_image_of_mem _ (mem_univ x)))
  refine ⟨3 * M + 5, fun g ε hε h₀ hc x => ?_⟩
  obtain ⟨u, _, v, _, h⟩ := hc ⊥ x
  have hl : |f u - f v| ≤ 2 * M :=
    abs_le.mpr ⟨by linarith [hb u, hb v], by linarith [hb u, hb v]⟩
  have ht := abs_le.mp (h.trans (add_le_add_left hl _))
  exact ⟨by linarith [hb ⊥, abs_lt.mp h₀], by linarith [hb ⊥, abs_lt.mp h₀]⟩

/-- Every sequence of centers whose tests contain `f`, at vanishing precisions bounded
by one, has a pointwise ultrafilter limit in the continuous function space. -/
theorem centers_limit (e : K ≃ₜ X) (f : CpSpace X) (g : ℕ → CpSpace X) (ε : ℕ → ℝ)
    (he : Tendsto ε atTop (𝓝 0)) (he' : ∀ n, ε n ≤ 1)
    (hc : ∀ n, |f.val (e ⊥) - (g n).val (e ⊥)| < ε n ∧
      Controlled (f.val ∘ e) ((g n).val ∘ e) (ε n)) :
    ∃ h : CpSpace X, Tendsto g ((Ultrafilter.of (atTop : Filter ℕ)) : Filter ℕ) (𝓝 h) := by
  let l : Ultrafilter ℕ := Ultrafilter.of atTop
  let G : ℕ → K → ℝ := fun n => (g n).val ∘ e
  have hf := f.property.comp e.continuous
  obtain ⟨M, hM⟩ := uniform_bound hf
  have hcomp : IsCompact {h : K → ℝ | ∀ x, h x ∈ Icc (-M) M} :=
    isCompact_pi_infinite fun _ => isCompact_Icc
  obtain ⟨h, _, hh⟩ := hcomp.ultrafilter_le_nhds (l.map G) (le_principal_iff.mpr
    (show ∀ᶠ n in (l : Filter ℕ), ∀ x, G n x ∈ Icc (-M) M from
      Eventually.of_forall fun n => hM _ _ (he' n) (hc n).1 (hc n).2))
  have ht : Tendsto G (l : Filter ℕ) (𝓝 h) := hh
  have hcont := continuous_limit hf G ε (he.mono_left (Ultrafilter.of_le _))
    (fun n => (hc n).2) ht
  refine ⟨⟨h ∘ e.symm, hcont.comp e.symm.continuous⟩, ?_⟩
  apply tendsto_subtype_rng.mpr
  apply tendsto_pi_nhds.mpr
  intro x
  simpa only [G, comp_apply, e.apply_symm_apply] using tendsto_pi_nhds.mp ht (e.symm x)

end TopologyByExample.OpenProblems.Solutions.TbeOp0223
