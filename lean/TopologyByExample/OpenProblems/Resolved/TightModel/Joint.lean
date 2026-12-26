/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.TailModel
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Bridge
import all TopologyByExample.OpenProblems.Resolved.CccIncidence.Bridge
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.Iteration.Continuum

/-!
# Two partition principles and two cardinal bounds in one extension

The restricted Martin's axiom over the constructible model supplies both lower
bounds. In the extension by the merging tree they hold together with row escape
and the asymmetric splitting principle. The cardinal argument adapts the proof
in Forcing.CoherentTree.Models written by Claude (Anthropic's AI model) under the
direction of David R. MacIver.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CardinalCharacteristics Forcing Forcing.TransitiveModel Forcing.CoherentTree


/-- The four inputs obtained in the finite support model followed by the tree. -/
def TreeInputs : Prop :=
  ℵ₁ < boundingNumber ∧ ℵ₁ < splittingNumber ∧ RowEscape ∧
    TailSplit.SplitIn (Set.univ : Set ZFSet.{0})

/-- Certificate for the lower bound on the bounding number. -/
def boundCert : ConsistentWithZFC (ℵ₁ < boundingNumber) :=
  boundingNumberEqAleph1IndependentOfZFC.consistentNot.congr
    ⟨fun hn ↦ lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm hn), fun h ↦ h.ne'⟩

/-- Certificate for the lower bound on the splitting number. -/
def splitCert : ConsistentWithZFC (ℵ₁ < splittingNumber) :=
  splittingNumberEqAleph1IndependentOfZFC.consistentNot.congr
    ⟨fun hn ↦ lt_of_le_of_ne aleph_one_le_splittingNumber (Ne.symm hn), fun h ↦ h.ne'⟩

private theorem in_extension (N : CTM.{0}) {S : ZFSet.{0}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) {G : Set ZFSet.{0}}
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)
    (hb : ¬ BoundingNumberEqAleph1In N.carrier)
    (hs : ¬ SplittingNumberEqAleph1In N.carrier)
    (hc : ContinuumEqAleph2In N.carrier) (hp : PowerAleph1EqContinuumIn N.carrier) :
    Satisfies (N.extend _ hG).carrier boundCert.sentence ∧
      Satisfies (N.extend _ hG).carrier splitCert.sentence ∧
      Satisfies (N.extend _ hG).carrier RowEscape.consistent.sentence ∧
      Satisfies (N.extend _ hG).carrier TailSplit.splitConsistent.sentence ∧
      Satisfies (N.extend _ hG).carrier powerAleph1EqContinuumSentence ∧
      Satisfies (N.extend _ hG).carrier continuumEqAleph2Sentence := by
  have h2 : ContinuumEqAleph2In (N.extend _ hG).carrier := by
    unfold ContinuumEqAleph2In
    rw [souslinTree_powersetIn_omega_eq N hS hT hG,
      ccc_aleph2In_eq N _ (b3SouslinTreePoset_hasCCC S hS hT) hG]
    have h := @souslinTree_hasInjectionIn_iff N S hS hT G hG
    exact ⟨(h aleph2In_mem (powersetIn_mem omega_mem)).mpr hc.1,
      (h (powersetIn_mem omega_mem) aleph2In_mem).mpr hc.2⟩
  have hb' : Satisfies (N.extend _ hG).carrier boundCert.sentence := fun h ↦ hb
    ((souslinTree_boundingNumberEqAleph1In_iff N hS hT hG).mp
      (satisfies_boundingNumberEqAleph1Sentence_iff.mp h))
  have hs' : Satisfies (N.extend _ hG).carrier splitCert.sentence := fun h ↦ hs
    ((souslinTree_splittingNumberEqAleph1In_iff N hS hT hG).mp
      (satisfies_splittingNumberEqAleph1Sentence_iff.mp h))
  exact ⟨hb', hs', (RowEscape.sentence_exists.choose_spec.2 _).mpr
    (RowEscape.tree_escape N hS hT hG), (TailSplit.exists_sentence.choose_spec.2 _).mpr
      (TailSplit.splitIn_extension N hS hT hG), satisfies_powerAleph1EqContinuumSentence_iff.mpr
        ((souslinTree_powerAleph1EqContinuumIn_iff N hS hT hG).mpr hp),
      satisfies_continuumEqAleph2Sentence_iff.mpr h2⟩

/-- The four inputs hold together with the arithmetic required for diamond on ω₂. -/
theorem joint :
    ∃ M : CTM.{0}, Satisfies M.carrier boundCert.sentence ∧
      Satisfies M.carrier splitCert.sentence ∧ Satisfies M.carrier RowEscape.consistent.sentence ∧
      Satisfies M.carrier TailSplit.splitConsistent.sentence ∧
      Satisfies M.carrier powerAleph1EqContinuumSentence ∧
      Satisfies M.carrier continuumEqAleph2Sentence := by
  obtain ⟨N, S, hS, hT, -, hMA, hCH, hc2, hpow⟩ := exists_ctm_martinAxiomFor_merging.{0}
  let P := b3SouslinTreePoset S hS hT
  have hP : HasCCC N.carrier P := b3SouslinTreePoset_hasCCC S hS hT
  have hMAs : b3MAaleph1SigmaCentred N.carrier := fun Q hQ ↦
    hMA Q (b3_prod_hasCCC_of_sigmaCentred Q _ hQ hP)
  have hSC := b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMAs hc2
  have ht : ¬ TowerNumberEqAleph1In N.carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
      (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
        (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hSC))
  obtain ⟨G, hG, -⟩ := exists_generic N P P.one_mem_P
  exact ⟨N.extend P hG, in_extension N hS hT hG
    (b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMAs)
    (fun h ↦ ht (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In h)) hc2 hpow⟩

/-- One countable transitive model satisfies the four sentences, including both
tree principles with the same generic branch. -/
def treeInputsConsistent : ConsistentWithZFC TreeInputs := by
  let M := joint.choose
  have hb := joint.choose_spec.1
  have hs := joint.choose_spec.2.1
  have hr := joint.choose_spec.2.2.1
  have hp := joint.choose_spec.2.2.2.1
  let p := RowEscape.consistent.and TailSplit.splitConsistent ⟨M, hr, hp⟩
  let q := splitCert.and p ⟨M, hs, hr, hp⟩
  exact boundCert.and q ⟨M, hb, hs, hr, hp⟩

/-- Cardinal arithmetic and the tree principles in the very same model. -/
def arithmeticConsistent : ConsistentWithZFC
    (TreeInputs ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠 ∧ 𝔠 = ℵ_ 2) := by
  let M := joint.choose
  have har := joint.choose_spec.2.2.2.2
  let r := powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC.and
    continuumEqAleph2IndependentOfZFC.toConsistentWithZFC ⟨M, har⟩
  exact treeInputsConsistent.and r ⟨M, ⟨joint.choose_spec.1, joint.choose_spec.2.1,
    joint.choose_spec.2.2.1, joint.choose_spec.2.2.2.1⟩, har⟩

/-- The sentence of the arithmetic certificate holds in any binary Souslin
extension whose ground model has the two strict bounds and the two power
equalities. Thus the certificate can also be used after a proper iteration. -/
theorem satisfies_arithmetic (N : CTM.{0}) {S : ZFSet.{0}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) {G : Set ZFSet.{0}}
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)
    (hb : ¬ BoundingNumberEqAleph1In N.carrier)
    (hs : ¬ SplittingNumberEqAleph1In N.carrier)
    (hc : ContinuumEqAleph2In N.carrier) (hp : PowerAleph1EqContinuumIn N.carrier) :
    Satisfies (N.extend _ hG).carrier arithmeticConsistent.sentence := by
  obtain ⟨h₁, h₂, h₃, h₄, h₅⟩ := in_extension N hS hT hG hb hs hc hp
  exact ⟨⟨h₁, h₂, h₃, h₄⟩, h₅⟩

end TopologyByExample.TightReflection
