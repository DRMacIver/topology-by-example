/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Equicontinuous approximate right inverses give a right inverse

Problem TBE-OP-4600 (Boxer, Lewis's Problem 58) asks: if `f : X → Y` is a continuous surjection
between compact metric spaces and continuous maps `gₙ : Y → X` satisfy
`dist (f (gₙ y)) y < 1 / (n + 1)` and form a uniformly equicontinuous family, must `f` have a
continuous right inverse? The answer is yes.

Fix an ultrafilter `𝒰` on `ℕ` finer than `atTop`. By compactness of `X`, for each `y` the points
`gₙ y` converge along `𝒰` to a point `h y`. Equicontinuity passes to the limit, so `h` is
uniformly continuous, and `f (h y)` is the limit along `𝒰` of `f (gₙ y)`, which tends to `y`.
Neither the surjectivity of `f` nor the compactness of `Y` is needed. The answer is elementary
for the question as printed.

## References and sources

* E. Pearl (ed.), *Problems from Topology Proceedings*, Topology Atlas, 2003, W. Lewis,
  "Continuum theory problems", Problems 57–58 and the notes to Problem 57, p. 171, and the
  definition of an `r`-mapping on p. 172 (read).

The question uses an arbitrary null sequence `εₙ` instead of `1 / (n + 1)`; passing to a
subsequence reduces it to this form. The argument
(an Arzelà–Ascoli type limit) was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked
for help on this problem, and checked by the agents and by Lean. Not claimed as new; not checked
by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4600

/-- The answer to Boxer's question is positive. -/
theorem proved : PearlTopologyProceedings2.Lewis58BoxerEquicontinuousAriMapIsRMap := by
  intro X Y _ _ f g hX hY hf _ hg happrox hequi
  let 𝒰 : Ultrafilter ℕ := Ultrafilter.of atTop
  have h𝒰 : (𝒰 : Filter ℕ) ≤ atTop := Ultrafilter.of_le atTop
  have hlim : ∀ y, ∃ x, Tendsto (fun n => g n y) 𝒰 (𝓝 x) := fun y => by
    obtain ⟨x, -, hx⟩ := isCompact_univ.ultrafilter_le_nhds (𝒰.map fun n => g n y)
      (by simp)
    exact ⟨x, hx⟩
  choose h hh using hlim
  refine ⟨h, ?_, fun y => ?_⟩
  · refine (Metric.uniformContinuous_iff.2 fun ε hε => ?_).continuous
    obtain ⟨δ, hδ, hδ'⟩ := hequi (ε / 2) (half_pos hε)
    refine ⟨δ, hδ, fun {y z} hyz => ?_⟩
    have hd : Tendsto (fun n => dist (g n y) (g n z)) 𝒰 (𝓝 (dist (h y) (h z))) :=
      (hh y).dist (hh z)
    have : dist (h y) (h z) ≤ ε / 2 :=
      le_of_tendsto hd (Eventually.of_forall fun n => (hδ' n y z hyz).le)
    linarith
  · have h1 : Tendsto (fun n => f (g n y)) 𝒰 (𝓝 (f (h y))) :=
      (hf.tendsto _).comp (hh y)
    have h2 : Tendsto (fun n => f (g n y)) atTop (𝓝 y) := by
      rw [tendsto_iff_dist_tendsto_zero]
      refine squeeze_zero (fun n => dist_nonneg) (fun n => (happrox n y).le)
        tendsto_one_div_add_atTop_nhds_zero_nat
    exact tendsto_nhds_unique h1 (h2.mono_left h𝒰)

end TopologyByExample.OpenProblems.Solutions.TbeOp4600
