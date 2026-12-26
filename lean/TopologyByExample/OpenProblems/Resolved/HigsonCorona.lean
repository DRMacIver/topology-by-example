/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RemainderStars
public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# The Higson corona of a coarse structure on `ℕ`

For every family `ℰ` of entourages on `ℕ` the free ultrafilters are mapped to a compact Hausdorff
space by sending `p` to the family of the limits along `p` of the bounded slowly oscillating
functions. The image of this map is the Higson corona of `ℰ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.HigsonImage

open TopologyByExample.OpenProblems

/-- A bounded function has a limit along each free ultrafilter, depending continuously on it. -/
theorem exists_limit {f : ℕ → ℝ} (hf : ∃ M : ℝ, ∀ n, |f n| ≤ M) :
    ∃ F : BetaNatRemainder → ℝ, Continuous F ∧
      ∀ p, Tendsto f (p.val : Filter ℕ) (𝓝 (F p)) := by
  obtain ⟨M, hM⟩ := hf
  let g : ℕ → Icc (-M) M := fun n ↦ ⟨f n, abs_le.1 (hM n)⟩
  refine ⟨fun p ↦ ((Ultrafilter.extend g p.val : Icc (-M) M) : ℝ), ?_, fun p ↦ ?_⟩
  · exact continuous_subtypeVal.comp ((continuous_ultrafilter_extend g).comp
      continuous_subtypeVal)
  · have h : Tendsto g (p.val : Filter ℕ) (𝓝 (Ultrafilter.extend g p.val)) :=
      ultrafilter_extend_eq_iff.1 rfl
    exact (continuous_subtypeVal.tendsto _).comp h

/-- Every family of entourages on `ℕ` has a Higson corona. -/
theorem exists_higsonCoronaMap (ℰ : Set (Set (ℕ × ℕ))) :
    ∃ (K : Type) (_ : TopologicalSpace K) (q : BetaNatRemainder → K),
      QagtPartQ3.IsHigsonCoronaMap ℰ K q := by
  have := RemainderStars.compactSpace_remainder
  choose F hFc hF using
    fun f : {f : ℕ → ℝ // QagtPartQ3.IsSlowlyOscillatingNat ℰ f} ↦ exists_limit f.property.1
  let Φ : BetaNatRemainder → ({f : ℕ → ℝ // QagtPartQ3.IsSlowlyOscillatingNat ℰ f} → ℝ) :=
    fun p f ↦ F f p
  have hΦ : Continuous Φ := continuous_pi hFc
  refine ⟨range Φ, inferInstance, rangeFactorization Φ, ?_, inferInstance,
    hΦ.rangeFactorization, rangeFactorization_surjective, fun p₁ p₂ ↦ ?_⟩
  · exact isCompact_iff_compactSpace.1 (isCompact_range hΦ)
  · constructor
    · intro h f hf r₁ r₂ h₁ h₂
      have h' : F ⟨f, hf⟩ p₁ = F ⟨f, hf⟩ p₂ := congrFun (congrArg Subtype.val h) ⟨f, hf⟩
      rw [tendsto_nhds_unique h₁ (hF ⟨f, hf⟩ p₁), h', tendsto_nhds_unique (hF ⟨f, hf⟩ p₂) h₂]
    · intro h
      apply Subtype.ext
      funext f
      exact h f.val f.property _ _ (hF f p₁) (hF f p₂)

end TopologyByExample.OpenProblems.Resolved.HigsonImage

end
