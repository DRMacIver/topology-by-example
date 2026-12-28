/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.PsiCohenIndependence
public import TopologyByExample.Axioms.Independence.MeagreCovering
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Theorems.GammaSelection
import TopologyByExample.OpenProblems.Resolved.LambdaChains

/-!
# Selections from τ-covers in the Cohen model

Suppose that all λ-sets have size at most `ℵ₁` and that Baire space is not the union of `ℵ₁`
meagre sets. Both statements hold after adding `ω₂` Cohen reals to a model of the continuum
hypothesis. Then every family of sets of natural numbers that is a chain modulo finite sets has a
coinitial subfamily of size at most `ℵ₁`, and one member of each of countably many finite sets can
be selected so that the selection meets all members of the chain. Hence every set of reals with the
property `S_fin(Ω, Τ)` satisfies `S₁(Γ, 𝒪)`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenSelections

open SelectionPrinciples CardinalCharacteristics PsiPartitions Forcing

/-- All λ-sets have size at most `ℵ₁`, and `ℵ₁` meagre sets do not cover Baire space. -/
def SmallLambdaLargeCovering : Prop := SmallLambdaSets ∧ ℵ₁ < meagreCoveringNumber

/-- The sentence that expresses `SmallLambdaLargeCovering`. -/
noncomputable def sentence : ZFFormula :=
  .and PsiCohen.exists_sentence.choose (.not meagreCoveringEqAleph1Sentence)

theorem sentence_iff (M : Set ZFSet.{0}) [TransitiveModel M] :
    Satisfies M sentence ↔ PsiCohen.NoPartitionIn M ∧ ¬MeagreCoveringEqAleph1In M :=
  and_congr (PsiCohen.exists_sentence.choose_spec.2 M)
    (not_congr (meagreCoveringEqAleph1Sentence_iff M))

/-- The hypothesis holds after adding `ω₂` Cohen reals to a model of the continuum hypothesis, and
it fails under the continuum hypothesis. -/
noncomputable def smallLambdaLargeCoveringIndependentOfZFC :
    IndependentOfZFC SmallLambdaLargeCovering where
  sentence := sentence
  isSentence := by
    have h := PsiCohen.exists_sentence.choose_spec.1
    have h' := exists_meagreCovering_sentence.choose_spec.1
    change max PsiCohen.exists_sentence.choose.freeBound
      exists_meagreCovering_sentence.choose.freeBound = 0
    rw [h, h']
    rfl
  faithful := (sentence_iff Set.univ).trans (and_congr
    (PsiCohen.noPartitionIn_univ_iff.trans smallLambdaSets_iff.symm)
    ((not_congr meagreCoveringEqAleph1In_univ_iff).trans
      ⟨fun hn ↦ lt_of_le_of_ne aleph_one_le_meagreCoveringNumber (Ne.symm hn), fun h ↦ h.ne'⟩))
  model := by
    obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{0}
    let P := CohenSymmetry.Add M.carrier
    obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
    exact ⟨M.extend P hG, (sentence_iff _).mpr ⟨PsiCohen.noPartition_extension M hCH hG,
      cohenPoset_not_meagreCoveringEqAleph1In M aleph2In_mem
        not_hasInjectionIn_aleph2In_aleph1In hG⟩⟩
  model_not := by
    obtain ⟨M, h⟩ := exists_ctm_ch_constructible.{0}
    exact ⟨M, fun hs ↦ hs.2 (meagreCoveringSentence_of_ch h)⟩

/-- Fewer than `cov(ℳ)` many conditions, each of which can be met at infinitely many places, are
met by one function. -/
theorem exists_meeting {ι : Type} (hι : #ι < meagreCoveringNumber) {B : ι → ℕ → Set ℕ}
    (hB : ∀ i, ∃ᶠ n in atTop, (B i n).Nonempty) : ∃ g : ℕ → ℕ, ∀ i, ∃ n, g n ∈ B i n := by
  let A (i : ι) : Set (ℕ → ℕ) := {g | ∀ n, g n ∉ B i n}
  have hA (i) : IsMeagre (A i) := by
    refine IsNowhereDense.isMeagre ?_
    have hc : IsClosed (A i) := by
      have : A i = ⋂ n, (fun g : ℕ → ℕ ↦ g n) ⁻¹' (B i n)ᶜ := by
        ext g
        simp [A]
      rw [this]
      exact isClosed_iInter fun n ↦ (isClosed_discrete _).preimage (continuous_apply n)
    rw [IsNowhereDense, hc.closure_eq, interior_eq_empty_iff_dense_compl]
    intro g
    choose! k hk using fun n (h : (B i n).Nonempty) ↦ h
    have ht : Tendsto (fun n ↦ Function.update g n (k n)) atTop (𝓝 g) := by
      refine tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' ?_
      exact (eventually_gt_atTop j).mono fun n hn ↦ (Function.update_of_ne hn.ne ..).symm
    refine mem_closure_of_frequently_of_tendsto ((hB i).mono fun n hn hg ↦ hg n ?_) ht
    rw [Function.update_self]
    exact hk n hn
  have hne : ⋃₀ range A ≠ Set.univ := sUnion_ne_univ_of_mk_lt_meagreCoveringNumber
    (forall_mem_range.mpr hA) (mk_range_le.trans_lt hι)
  obtain ⟨g, hg⟩ := not_forall.mp (fun h ↦ hne (eq_univ_of_forall h))
  refine ⟨g, fun i ↦ ?_⟩
  by_contra! hn
  exact hg (mem_sUnion.mpr ⟨_, mem_range_self i, hn⟩)

/-- Under the hypothesis, `S_fin(Γ, Τ)` implies `S₁(Γ, 𝒪)`. -/
theorem sOne_of_sfin (h : SmallLambdaLargeCovering) {X : Type} [TopologicalSpace X]
    (hX : SelectionSfin (gammaCovers X) (SpmAndArxivSurveys.tauCovers X)) :
    SelectionS1 (gammaCovers X) (openCovers X) := by
  classical
  intro 𝒰 h𝒰
  obtain ⟨ℱ, hℱ, hτ⟩ := hX 𝒰 h𝒰
  obtain ⟨x₀⟩ : Nonempty X := (h𝒰 0).1.toIsCover.nonempty_type
  have hsel (n) : ∃ s : ℕ → Set X, (∀ k, s k ∈ 𝒰 n) ∧ ∀ u ∈ ℱ n, ∃ k, s k = u := by
    rcases (ℱ n).eq_empty_or_nonempty with h0 | hne
    · obtain ⟨u, hu⟩ := (h𝒰 n).1.toIsCover.nonempty
      exact ⟨fun _ ↦ u, fun _ ↦ hu, by simp [h0]⟩
    · obtain ⟨s, hs⟩ := (hℱ n).1.countable.exists_eq_range hne
      exact ⟨s, fun k ↦ (hℱ n).2 (hs ▸ mem_range_self k), fun u hu ↦ by rwa [hs] at hu⟩
  choose s hs hsℱ using hsel
  set 𝒱 := ⋃ n, ℱ n
  have hcount : 𝒱.Countable := countable_iUnion fun n ↦ (hℱ n).1.countable
  have hinf : 𝒱.Infinite := (hτ.2.1 x₀).mono (sep_subset _ _)
  obtain ⟨hd⟩ := countable_infinite_iff_nonempty_denumerable.mp ⟨hcount, hinf⟩
  let V (j : ℕ) : Set X := ((Denumerable.eqv 𝒱).symm j).val
  have hV : Function.Injective V := Subtype.val_injective.comp (Denumerable.eqv 𝒱).symm.injective
  have hVs {u} (hu : u ∈ 𝒱) : ∃ j, V j = u :=
    ⟨Denumerable.eqv 𝒱 ⟨u, hu⟩, by simp [V]⟩
  let a (x : X) : Set ℕ := {j | x ∈ V j}
  have ha (x) : (a x).Infinite := by
    refine Infinite.of_image V ((hτ.2.1 x).mono ?_)
    rintro u ⟨hu, hx⟩
    obtain ⟨j, rfl⟩ := hVs hu
    exact ⟨j, hx, rfl⟩
  have hac (x y) : (a x \ a y).Finite ∨ (a y \ a x).Finite := by
    refine (hτ.2.2 x y).imp (fun hf ↦ ?_) fun hf ↦ ?_
    all_goals
      refine Finite.of_finite_image (f := V) (hf.subset ?_) hV.injOn
      rintro _ ⟨j, hj, rfl⟩
      exact ⟨((Denumerable.eqv 𝒱).symm j).property, hj.1, hj.2⟩
  obtain ⟨S, hS, hSx⟩ := LambdaChains.exists_coinitial h.1 hac
  let B (i : S × ℕ) (n : ℕ) : Set ℕ := {k | ∃ j ∈ a i.1, i.2 ≤ j ∧ V j = s n k}
  have hB (i) : ∃ᶠ n in atTop, (B i n).Nonempty := by
    refine frequently_atTop.mpr fun N ↦ ?_
    have h1 : (V '' (a i.1 \ Iio i.2) \ ⋃ n ∈ Iio N, ℱ n).Nonempty :=
      ((((ha i.1).sdiff (finite_Iio _)).image hV.injOn).sdiff
        ((finite_Iio N).biUnion fun n _ ↦ (hℱ n).1)).nonempty
    obtain ⟨_, ⟨j, hj, rfl⟩, hjN⟩ := h1
    obtain ⟨n, hn⟩ := mem_iUnion.mp ((Denumerable.eqv 𝒱).symm j).property
    obtain ⟨k, hk⟩ := hsℱ n _ hn
    exact ⟨n, not_lt.mp fun hnN ↦ hjN (mem_biUnion (mem_Iio.mpr hnN) hn),
      k, j, hj.1, not_lt.mp hj.2, hk.symm⟩
  have hcard : #(S × ℕ) < meagreCoveringNumber := by
    refine lt_of_le_of_lt ?_ h.2
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_mul' hS (aleph0_le_aleph 1)).trans_eq (mul_eq_self (aleph0_le_aleph 1))
  obtain ⟨g, hg⟩ := exists_meeting hcard hB
  refine ⟨fun n ↦ s n (g n), fun n ↦ hs n _, ⟨⟨range_nonempty _, fun x ↦ ?_, ?_⟩, ?_⟩⟩
  · obtain ⟨y, hy, hyx⟩ := hSx x
    obtain ⟨m, hm⟩ := hyx.bddAbove
    obtain ⟨n, j, hj, hmj, hjn⟩ := hg (⟨y, hy⟩, m + 1)
    refine ⟨_, mem_range_self n, ?_⟩
    have : j ∈ a x := by
      by_contra hc
      exact absurd (hm ⟨hj, hc⟩) (by lia)
    exact hjn ▸ this
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).1.not_univ (hn ▸ hs n (g n))
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hs n (g n))

/-- TBE-OP-2632. If all λ-sets have size at most `ℵ₁` and `cov(ℳ) > ℵ₁`, then `S_fin(Ω, Τ)`
implies `S₁(Γ, 𝒪)` for sets of reals. -/
theorem op2632 (h : SmallLambdaLargeCovering) :
    SpmAndArxivSurveys.SpmSfinOmegaTauImpliesS1GammaOpen := fun _ hX ↦
  sOne_of_sfin h fun 𝒰 h𝒰 ↦ hX 𝒰 fun n ↦ gammaCovers_subset_omegaCovers (h𝒰 n)

end TopologyByExample.OpenProblems.Resolved.CohenSelections
