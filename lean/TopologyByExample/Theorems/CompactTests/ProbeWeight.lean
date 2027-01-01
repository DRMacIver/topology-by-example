/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.StandardCompact
public import TopologyByExample.Theorems.SmallClasses

/-!
# The least weight of a compact Hausdorff probe with infinite image

The source and target have the same universe. The minimum is defined only given
the existence of a probe. In a Hausdorff target the minimum is attained by a
subspace inclusion. At countable weight the test amounts to the existence of an
injective convergent sequence, even if the target is not Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.CondensedTopology.Weight

open Cardinals Cardinals.Standard

universe u

/-- A compact Hausdorff space of weight at most `κ` maps continuously to `X`
with infinite image. -/
def HasProbeAtMost (X : Type u) [TopologicalSpace X] (κ : Cardinal.{u}) : Prop :=
  ∃ (K : Type u) (_ : TopologicalSpace K) (_ : CompactSpace K) (_ : T2Space K),
    weight K ≤ κ ∧ ∃ f : C(K, X), (range f).Infinite

/-- Some compact Hausdorff probe has infinite image in `X`. -/
def HasProbe (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ κ, HasProbeAtMost X κ

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {κ μ : Cardinal.{u}}

/-- The least weight of a compact Hausdorff probe with infinite image.
The witness rules out the empty infimum. -/
def leastWeight (_h : HasProbe X) : Cardinal.{u} :=
  sInf {κ | HasProbeAtMost X κ}

/-- Relaxing the weight bound preserves the existence of a probe. -/
theorem HasProbeAtMost.mono (h : HasProbeAtMost X κ) (hle : κ ≤ μ) : HasProbeAtMost X μ := by
  obtain ⟨K, t, hc, ht, hw, hf⟩ := h
  exact ⟨K, t, hc, ht, hw.trans hle, hf⟩

/-- Every bound on a probe is infinite. -/
theorem HasProbeAtMost.aleph0_le (h : HasProbeAtMost X κ) : ℵ₀ ≤ κ := by
  obtain ⟨K, _, _, _, hw, _⟩ := h
  exact (aleph0_le_weight K).trans hw

/-- The infimum is attained. -/
theorem isLeast_leastWeight (h : HasProbe X) :
    IsLeast {κ | HasProbeAtMost X κ} (leastWeight h) :=
  isLeast_csInf h

/-- The admissible bounds form a closed upper ray. -/
theorem hasProbeAtMost_iff (h : HasProbe X) : HasProbeAtMost X κ ↔ leastWeight h ≤ κ :=
  ⟨fun hκ ↦ (isLeast_leastWeight h).2 hκ,
    fun hκ ↦ HasProbeAtMost.mono (isLeast_leastWeight h).1 hκ⟩

/-- An anticompact space admits no probe with infinite image. -/
theorem not_hasProbe_of_anticompact [AnticompactSpace X] : ¬ HasProbe X := by
  rintro ⟨κ, K, _, _, _, _, f, hi⟩
  exact hi (AnticompactSpace.finite_of_isCompact _ (isCompact_range f.continuous))

/-- Discrete spaces admit no probe with infinite image. -/
theorem not_hasProbe_of_discrete [DiscreteTopology X] : ¬ HasProbe X := by
  let : AnticompactSpace X := ⟨fun _ hc ↦ isCompact_iff_finite.mp hc⟩
  exact not_hasProbe_of_anticompact

/-- Continuous surjections onto compact Hausdorff spaces cannot increase weight. -/
theorem weight_le_of_surjective [CompactSpace Y] [T2Space Y] {f : X → Y}
    (hf : Continuous f) (hs : Function.Surjective f) : weight Y ≤ weight X :=
  (weight_le_networkWeight_of_compact Y).trans
    ((networkWeight_le_of_surjective hf hs).trans (networkWeight_le_weight X))

/-- For a Hausdorff target one may restrict to probes given by subspace inclusions. -/
theorem hasProbeAtMost_iff_exists_compact [T2Space X] :
    HasProbeAtMost X κ ↔ ∃ A : Set X, IsCompact A ∧ A.Infinite ∧ weight A ≤ κ := by
  constructor
  · rintro ⟨K, _, _, _, hw, f, hi⟩
    have hc := isCompact_range f.continuous
    have := isCompact_iff_compactSpace.mp hc
    exact ⟨range f, hc, hi, (weight_le_of_surjective f.continuous.rangeFactorization
      rangeFactorization_surjective).trans hw⟩
  · rintro ⟨A, hc, hi, hw⟩
    refine ⟨A, inferInstance, isCompact_iff_compactSpace.mp hc, inferInstance, hw,
      ⟨Subtype.val, continuous_subtypeVal⟩, ?_⟩
    exact hi.mono fun x hx ↦ ⟨⟨x, hx⟩, rfl⟩

/-- For a Hausdorff target the only obstruction to existence is anticompactness. -/
theorem hasProbe_iff_not_anticompact [T2Space X] : HasProbe X ↔ ¬ AnticompactSpace X := by
  refine ⟨fun h ha ↦ not_hasProbe_of_anticompact h, fun ha ↦ ?_⟩
  by_contra hn
  exact ha ⟨fun A hc ↦ by
    by_contra hi
    exact hn ⟨weight A, hasProbeAtMost_iff_exists_compact.mpr ⟨A, hc, hi, le_rfl⟩⟩⟩

/-- In a Hausdorff space the least probe weight equals the least weight of an
infinite compact subspace. -/
theorem isLeast_compact_weights [T2Space X] (h : HasProbe X) :
    IsLeast {κ | ∃ A : Set X, IsCompact A ∧ A.Infinite ∧ weight A = κ} (leastWeight h) := by
  have hle (A : Set X) (hc : IsCompact A) (hi : A.Infinite) : leastWeight h ≤ weight A :=
    (hasProbeAtMost_iff h).mp (hasProbeAtMost_iff_exists_compact.mpr ⟨A, hc, hi, le_rfl⟩)
  obtain ⟨A, hc, hi, hw⟩ := hasProbeAtMost_iff_exists_compact.mp (isLeast_leastWeight h).1
  refine ⟨⟨A, hc, hi, le_antisymm hw (hle A hc hi)⟩, ?_⟩
  rintro _ ⟨B, hb, hinf, rfl⟩
  exact hle B hb hinf

/-- An infinite compact Hausdorff space tests itself. -/
theorem hasProbeAtMost_weight (X : Type u) [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [Infinite X] : HasProbeAtMost X (weight X) :=
  ⟨X, inferInstance, inferInstance, inferInstance, le_rfl, ContinuousMap.id X,
    infinite_range_of_injective Function.injective_id⟩

/-- The least probe weight is bounded above by the weight of the compact Hausdorff
target itself. -/
theorem leastWeight_le_weight [CompactSpace X] [T2Space X] [Infinite X] (h : HasProbe X) :
    leastWeight h ≤ weight X :=
  (hasProbeAtMost_iff h).mp (hasProbeAtMost_weight X)

/-- At countable weight a probe with infinite image is equivalent to an injective
convergent sequence. The limit need not be unique. -/
theorem hasProbeAtMost_aleph0_iff :
    HasProbeAtMost X ℵ₀ ↔ HasNontrivialConvergentSequence X := by
  constructor
  · rintro ⟨K, _, _, _, hw, f, hi⟩
    have : SecondCountableTopology K :=
      weight_eq_aleph0_iff.mp (le_antisymm hw (aleph0_le_weight K))
    have := hi.to_subtype
    let g := Infinite.natEmbedding (range f)
    obtain ⟨x, -, φ, hφ, ht⟩ := IsSeqCompact.range f.continuous.seqContinuous
      (x := fun n ↦ (g n).val) (fun n ↦ (g n).property)
    exact ⟨_, x, (Subtype.val_injective.comp g.injective).comp hφ.injective, ht⟩
  · intro h
    obtain ⟨u, x, hu, ht⟩ := h.out
    let g (z : OnePoint ℕ) := OnePoint.elim z x u
    have hg : Continuous g := (OnePoint.continuous_iff_from_nat g).mpr ht
    let e : ULift.{u} (OnePoint ℕ) ≃ₜ OnePoint ℕ := Homeomorph.ulift
    have : SecondCountableTopology (OnePoint ℕ) :=
      weight_eq_aleph0_iff.mp ((weight_onePoint ℕ).trans (weight_eq_aleph0_iff.mpr inferInstance))
    refine ⟨ULift.{u} (OnePoint ℕ), inferInstance, inferInstance, inferInstance,
      (weight_eq_aleph0_iff.mpr e.isEmbedding.secondCountableTopology).le,
      ⟨g ∘ e, hg.comp e.continuous⟩, infinite_of_injective_forall_mem hu ?_⟩
    exact fun n ↦ ⟨ULift.up (OnePoint.some n), rfl⟩

/-- An injective convergent sequence realizes the smallest possible weight. -/
theorem leastWeight_eq_aleph0_iff (h : HasProbe X) :
    leastWeight h = ℵ₀ ↔ HasNontrivialConvergentSequence X := by
  rw [← hasProbeAtMost_aleph0_iff, hasProbeAtMost_iff h]
  exact ⟨fun e ↦ e.le, fun hl ↦ le_antisymm hl (HasProbeAtMost.aleph0_le
    (isLeast_leastWeight h).1)⟩

/-- Without an injective convergent sequence every possible probe with infinite
image has uncountable weight. -/
theorem aleph0_lt_leastWeight (h : HasProbe X) (hn : ¬ HasNontrivialConvergentSequence X) :
    ℵ₀ < leastWeight h :=
  lt_of_not_ge fun hle ↦ hn (hasProbeAtMost_aleph0_iff.mp ((hasProbeAtMost_iff h).mpr hle))

/-- Even without separation the least bound is the exact weight of a source. -/
theorem exists_probe_of_leastWeight (h : HasProbe X) :
    ∃ (K : Type u) (_ : TopologicalSpace K) (_ : CompactSpace K) (_ : T2Space K),
      weight K = leastWeight h ∧ ∃ f : C(K, X), (range f).Infinite := by
  obtain ⟨K, t, hc, ht, hw, hf⟩ := (isLeast_leastWeight h).1
  exact ⟨K, t, hc, ht, le_antisymm hw ((hasProbeAtMost_iff h).mp
    ⟨K, t, hc, ht, le_rfl, hf⟩), hf⟩

/-- On an infinite compact Hausdorff space with no injective convergent sequence
the least probe weight exists and lies strictly above countable weight. -/
theorem exists_uncountable_leastWeight [CompactSpace X] [T2Space X] [Infinite X]
    (hn : ¬ HasNontrivialConvergentSequence X) :
    ∃ h : HasProbe X, ℵ₀ < leastWeight h ∧ leastWeight h ≤ weight X :=
  ⟨⟨_, hasProbeAtMost_weight X⟩, aleph0_lt_leastWeight _ hn, leastWeight_le_weight _⟩

end TopologyByExample.CondensedTopology.Weight
