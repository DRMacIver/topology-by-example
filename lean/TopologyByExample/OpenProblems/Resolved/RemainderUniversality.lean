/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
import TopologyByExample.Theorems.TinyBundle033
import TopologyByExample.Theorems.TinyBundle050
import TopologyByExample.Theorems.SparseTwin042
import TopologyByExample.Theorems.Connectedness

/-!
# Universality of the remainder and its continuous function space

A nonempty compact Hausdorff space of weight at most ℵ₁ embeds into a cube of
intervals. Resolve each interval by the Cantor space and take the preimage of
the embedded space. This compact zero-dimensional preimage still has weight
at most ℵ₁, so the zero-dimensional case of Parovičenko's theorem applies.
Under CH this covers every nonempty compactum of weight at most the continuum.
Pullback gives linear isometries of the corresponding function spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RemainderUniversality

open Solutions.TbeOp3216 Solutions.TbeOp2653 ClopenPatterns

private theorem boolWeight {J : Type} (hj : #J ≤ ℵ₁) :
    WeightAtMost (J → Bool) ℵ₁ := by
  let b : Bool → unitInterval := fun x => if x then 1 else 0
  have hi : Injective b := by
    intro x y h
    cases x <;> cases y <;> simp_all [b]
  have he := ((continuous_of_discreteTopology (f := b)).isClosedEmbedding hi).isEmbedding
  obtain ⟨B, hb, hc⟩ := exists_isTopologicalBasis_mk_eq_topWeight (J → unitInterval)
  exact WeightAtMost.of_isInducing (IsEmbedding.piMap fun _ : J => he).isInducing
    ⟨B, hb, hc.le.trans (topWeight_pi_unitInterval_le Cardinal.aleph0_lt_aleph_one.le hj)⟩

/-- Each nonempty compact Hausdorff space of weight at most ℵ₁ is a continuous image of ℕ*. -/
theorem image {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    [Nonempty K] (hw : topWeight K ≤ ℵ₁) :
    ∃ f : StoneCechRemainder → K, Continuous f ∧ Surjective f := by
  classical
  have ha := Cardinal.aleph0_lt_aleph_one.{0}.le
  obtain ⟨I, e, hi, he⟩ := exists_isEmbedding_pi_unitInterval ha hw
  obtain ⟨p, hp, hs⟩ := exists_nat_bool_continuous_surjective_of_compact unitInterval
  let q : (I × ℕ → Bool) → I → unitInterval := fun f i => p (fun n => f (i, n))
  have hq : Continuous q := continuous_pi fun i =>
    hp.comp (continuous_pi fun n => continuous_apply (i, n))
  have hqs : Surjective q := by
    intro x
    choose v hv using fun i => hs (x i)
    exact ⟨fun t => v t.1 t.2, funext hv⟩
  let S := q ⁻¹' range e
  have hclosed : IsClosed S := (isCompact_range he.continuous).isClosed.preimage hq
  have : CompactSpace S := isCompact_iff_compactSpace.mp hclosed.isCompact
  let r : S → range e := fun x => ⟨q x.val, x.property⟩
  have hr : Continuous r := (hq.comp continuous_subtypeVal).subtype_mk _
  have hrs : Surjective r := by
    rintro ⟨x, hx⟩
    obtain ⟨y, rfl⟩ := hqs x
    exact ⟨⟨y, hx⟩, rfl⟩
  have : Nonempty S := hrs.nonempty
  have : ZeroDimensionalSpace (I × ℕ → Bool) :=
    Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  have : ZeroDimensionalSpace S := zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  have hcard : #(I × ℕ) ≤ ℵ₁ := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
    exact (mul_le_mul' hi ha).trans (Cardinal.mul_eq_self ha).le
  have hS : WeightAtMost S ℵ₁ := WeightAtMost.of_isInducing IsInducing.subtypeVal
    (boolWeight hcard)
  obtain ⟨g, hg, hgs⟩ :=
    CompactHausdorff.parovicenko_zfc_surjection_of_zeroDimensional_weight_le_aleph_one hS
  let a := he.toHomeomorph.symm
  exact ⟨a ∘ r ∘ g, a.continuous.comp (hr.comp hg), a.surjective.comp (hrs.comp hgs)⟩

private theorem remainderImage {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    [Nonempty K] (hw : topWeight K ≤ ℵ₁) :
    ∃ f : BetaNatRemainder → K, Continuous f ∧ Surjective f := by
  obtain ⟨g, hg, hs⟩ := image hw
  exact ⟨g ∘ remainderHomeomorph, hg.comp remainderHomeomorph.continuous,
    hs.comp remainderHomeomorph.surjective⟩

/-- TBE-OP-1304 holds under CH without hereditary paracompactness. -/
theorem paracompact (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BetaNatAndUltrafilters.HereditarilyParacompactCompactWeightCImageBetaNatRemainder := by
  intro K _ _ _ _ _ hw
  exact remainderImage (hw.trans_eq h)

/-- TBE-OP-1312 holds under CH without the cellularity assumption. -/
theorem ccc (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SpmAndArxivSurveys.HartVanMillHereditarilyCccCompactWeightCImageRemainder := by
  intro K _ _ _ _ hw _
  exact remainderImage (hw.trans_eq h)

private theorem pullback {K L : Type} [TopologicalSpace K] [TopologicalSpace L]
    (hs : Nonempty K → ∃ f : L → K, Continuous f ∧ Surjective f) :
    ∃ T : C(K, ℝ) → C(L, ℝ), CompactaAndHomogeneity.IsBoundedLinearEmbeddingCK T := by
  cases isEmpty_or_nonempty K with
  | inl he =>
    refine ⟨fun _ => 0, ⟨?_, ?_, 1, zero_le_one, ?_⟩, 1, zero_lt_one, ?_⟩
    · simp
    · simp
    · intro f r hr _ y
      simpa
    · intro _ _ _ _ x
      exact isEmptyElim x
  | inr hn =>
    obtain ⟨g, hg, hgs⟩ := hs hn
    refine ⟨fun f => f.comp ⟨g, hg⟩, ⟨fun _ _ _ => rfl, fun _ _ _ => rfl, 1,
      zero_le_one, ?_⟩, 1, zero_lt_one, ?_⟩
    · intro f r _ hf y
      rw [one_mul]
      exact hf (g y)
    · intro f r _ hf x
      obtain ⟨y, rfl⟩ := hgs x
      rw [one_mul]
      exact hf y

/-- TBE-OP-0579 holds under CH with the remainder as the universal compactum. -/
theorem universal (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    CompactaAndHomogeneity.KoszmiderUniversalCompactumWeightC := by
  obtain ⟨B, hb, hc⟩ := StoneCechRemainder.weightAtMost_continuum
  refine ⟨StoneCechRemainder, inferInstance, inferInstance, inferInstance,
    (topWeight_le_of_isTopologicalBasis hb).trans hc, ?_⟩
  intro L _ _ _ hw
  exact pullback fun _ => image (hw.trans_eq h)

/-- TBE-OP-0584 fails under CH by precomposition with a surjection. -/
theorem noOmission (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ Opit2Ch38To55.KoszmiderBetaNatRemainderNotUniversalDensityC := by
  rintro ⟨K, _, _, _, hw, hn⟩
  exact hn (pullback fun _ => remainderImage (hw.trans_eq h))

end TopologyByExample.OpenProblems.Resolved.RemainderUniversality
