/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CohenPairs.Pairs
public import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.Forcing.CohenPairs.Meeting
import TopologyByExample.Forcing.Layer025
import all TopologyByExample.Forcing.Bridge.MeagreCoveringSyntax
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax
import all TopologyByExample.Forcing.CohenPairs.Syntax
import TopologyByExample.Forcing.Examples.CohenGaps

/-!
# More than ℵ₁ Cohen reals meeting dense relations on pairs

After adding ℵ₂ Cohen reals, all the new reals together form an array with more than ℵ₁ rows
such that every dense relation on pairs of finite strings is met by all pairs of distinct rows
outside a countable set. The statement is a sentence of set theory, and the extension certifies
that it is consistent.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPairs

open PureDelta0 SparseAgreementIn CichonSyntax TransitiveModel CohenSymmetry

/-- An array of binary sequences whose index set does not inject into ω₁, such that every dense
relation on pairs of finite strings is met by all pairs of distinct rows outside a countable
set. -/
def LargeIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ I ∈ M, ¬HasInjectionIn M I (aleph1In M) ∧ ∃ E ∈ M, Valid ZFSet.omega I E ∧
    ∀ R ∈ M, DenseRelation rndBinSeqs R →
      ∃ C ∈ M, HasInjectionIn M C ZFSet.omega ∧ AllPairs ZFSet.omega I rndBinSeqs R E C

private def LargeStatement : Body := fun M w κ _ S ↦
  ∃ I ∈ M, ¬HasInjectionIn M I κ ∧ ∃ E ∈ M, Valid w I E ∧ ∀ R ∈ M, DenseRelation S R →
    ∃ C ∈ M, HasInjectionIn M C w ∧ AllPairs w I S R E C

private theorem largeStatement_def : Expressible LargeStatement :=
  PureFormula.ex ((hasInjection_def 0 4).not.and
    (PureFormula.ex ((valid_def 6 1 0).toPureFormula.and
      (PureFormula.all ((dense_def 3 0).toPureFormula.imp
        (PureFormula.ex ((hasInjection_def 0 8).and
          (allPairs_def 8 3 4 1 2 0).toPureFormula)))))))

/-- A sentence expressing the existence of the large array in every transitive model. -/
theorem exists_large_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ LargeIn M) :=
  closed largeStatement_def LargeIn (fun _ ↦ Iff.rfl)

/-- Adding ℵ₂ Cohen reals gives an array with more than ℵ₁ rows. -/
theorem exists_large_model : ∃ N : CTM.{u}, LargeIn N.carrier := by
  obtain ⟨N⟩ := exists_ctm.{u}
  have hk : aleph2In N.carrier ∈ N.carrier := aleph2In_mem
  let P := cohenPoset N.carrier (aleph2In N.carrier) hk
  obtain ⟨G, hG, -⟩ := exists_generic N P P.one_mem_P
  refine ⟨N.extend P hG, _, subset_genericExtension P hG.one_mem hk, ?_, ?_⟩
  · have h := ccc_aleph2In_eq N P (cohenPoset_hasCCC hk) hG
    rw [← h]
    exact not_hasInjectionIn_aleph2In_aleph1In
  refine ⟨_, sUnion_mem (genericSet_mem_genericExtension P hG.toIsFilter), ?_, ?_⟩
  · intro i _ n _ b _ c _ hb hc
    obtain ⟨p, hp, hpb⟩ := ZFSet.mem_sUnion.mp hb
    obtain ⟨q, hq, hqc⟩ := ZFSet.mem_sUnion.mp hc
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed ((mem_genericSet hG.subset).mp hp)
      ((mem_genericSet hG.subset).mp hq)
    exact bit_unique hk (hG.subset hr) (((cohenPoset_le_iff hk).mp hrp).2.2 hpb)
      (((cohenPoset_le_iff hk).mp hrq).2.2 hqc)
  intro R hr hd
  obtain ⟨τ, ht, hn, rfl⟩ := hr
  have hb : rndBinSeqs ∈ N.carrier := rndBinSeqs_mem
  have hc : IsCountableIn N.carrier (ZFSet.prod rndBinSeqs rndBinSeqs) :=
    hasInjectionIn_prod_of_bounds omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      hb hb isCountableIn_rndBinSeqs isCountableIn_rndBinSeqs
  obtain ⟨F, hf, hsup, he⟩ := countable_nice_name N hk (prod_mem hb hb) hc ht hn
  obtain ⟨hm, -, g, hg, hi⟩ := (mem_cntSubsetsIn hk).mp hsup
  refine ⟨_, subset_genericExtension P hG.one_mem hm,
    ⟨g, subset_genericExtension P hG.one_mem hg, hi⟩, ?_⟩
  exact fun i h j h' hi' hj' hij ↦ hit_of_fresh N hk hG h h' hij hf
    (fun d h ↦ he d h G hG) hi' hj' hd

/-- The existence of the large array is consistent with ZFC. -/
def largeConsistent : ConsistentWithZFC (LargeIn (Set.univ : Set ZFSet.{0})) where
  sentence := exists_large_sentence.choose
  isSentence := exists_large_sentence.choose_spec.1
  faithful := exists_large_sentence.choose_spec.2 _
  model := by
    obtain ⟨N, h⟩ := exists_large_model.{0}
    exact ⟨N, (exists_large_sentence.choose_spec.2 _).mpr h⟩

end TopologyByExample.Forcing.CohenPairs
