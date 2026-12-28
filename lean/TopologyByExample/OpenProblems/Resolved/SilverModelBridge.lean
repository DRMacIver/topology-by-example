/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelSentence
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.Resolved.RemainderPoints

/-!
# P-points and the two Silver model applications

Translate the partition definition of P-point to the countable subfamily condition.
The two consistency constructors separate the model obligations for the
applications of Chodounský and Guzmán,
*There are no P-points in Silver extensions*, Theorems 6 and 7.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Set Filter Cardinal PorterWoodsMonkSetTheory

private theorem decode_mem {U : Ultrafilter ℕ} {a : ZFSet.{0}}
    (ha : a ∈ codeSetNatFamily U.sets) :
    decodeSetNat a ∈ U ∧ codeSetNat (decodeSetNat a) = a := by
  obtain ⟨_, A, hA, rfl⟩ := ZFSet.mem_sep.mp ha
  rw [decodeSetNat_codeSetNat]
  exact ⟨hA, rfl⟩

/-- The family of codes of the members of a P-point is an internal P-point. -/
theorem code_isPPointIn {U : Ultrafilter ℕ} (hu : SetTheory.IsPPointUltrafilter U) :
    IsPPointIn (Set.univ : Set ZFSet.{0}) (codeSetNatFamily U.sets) := by
  refine ⟨mem_univ _, fun A ha ↦ ?_, fun A B ha _ hb hs ↦ ?_, fun A B ha hb ↦ ?_,
    fun A _ ha ↦ ?_, fun C hc hs hct ↦ ?_⟩
  · obtain ⟨hm, e⟩ := decode_mem ha
    rw [← e, isInfiniteSubOmega_codeSetNat_iff]
    exact fun hf ↦ Ultrafilter.compl_mem_iff_notMem.mp (hu.1 hf.compl_mem_cofinite) hm
  · have h : decodeSetNat B ∈ U :=
      mem_of_superset (decode_mem ha).1 (fun _ h ↦ hs h)
    exact codeSetNat_decodeSetNat hb ▸ codeSetNat_mem_codeSetNatFamily_iff.mpr
      (show decodeSetNat B ∈ U.sets from h)
  · have hm : decodeSetNat A ∩ decodeSetNat B ∈ U := inter_mem (decode_mem ha).1 (decode_mem hb).1
    rw [← (decode_mem ha).2, ← (decode_mem hb).2, ← codeSetNat_inter]
    exact codeSetNat_mem_codeSetNatFamily_iff.mpr hm
  · by_cases h : decodeSetNat A ∈ U
    · rw [← codeSetNat_decodeSetNat ha]
      exact Or.inl (codeSetNat_mem_codeSetNatFamily_iff.mpr h)
    have e : codeSetNat (decodeSetNat A)ᶜ = ZFSet.omega \ A := by
      ext n
      rw [ZFSet.mem_sdiff]
      by_cases hn : n ∈ ZFSet.omega
      · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
        rw [zfNat_mem_codeSetNat_iff, and_iff_right hn]
        rfl
      exact iff_of_false (fun h' ↦ hn (codeSetNat_subset_omega _ h')) (fun h' ↦ hn h'.1)
    rw [← e]
    exact Or.inr (codeSetNat_mem_codeSetNatFamily_iff.mpr
      (Ultrafilter.compl_mem_iff_notMem.mpr h))
  · rcases (isCountableIn_iff_empty_or_surj hc).mp hct with rfl | ⟨f, _, hf, honto⟩
    · exact ⟨_, codeSetNat_mem_codeSetNatFamily_iff.mpr
        (show Set.univ ∈ U.sets from univ_mem), fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    let X (n : ℕ) := decodeSetNat (apply f (zfNat n))
    have hx : ∀ n, X n ∈ U := fun n ↦
      (decode_mem (hs (apply_mem_codomain hf (zfNat_mem_omega n)))).1
    obtain ⟨B, hB, hfin⟩ := RemainderPoints.exists_almost_subset hu X hx
    refine ⟨_, codeSetNat_mem_codeSetNatFamily_iff.mpr hB, fun A ha ↦ ?_⟩
    obtain ⟨k, hk, hka⟩ := honto A ha
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
    have he : codeSetNat (X n) = A := by
      unfold X
      rw [apply_eq_of_mem (isFunction_of_isFunc hf) hka, (decode_mem (hs ha)).2]
    rw [← he, almostSubset_codeSetNat_iff, TopologyByExample.almostSubset_iff]
    exact hfin n

/-- What the model must satisfy for TBE-OP-0943. -/
@[expose] def SmallDominating (M : Set ZFSet.{0}) [TransitiveModel M] : Prop :=
  DominatingNumberEqAleph1In M ∧ ¬ ∃ U, IsPPointIn M U

/-- What the model must satisfy for TBE-OP-0346. -/
@[expose] def LargeContinuum (M : Set ZFSet.{0}) [TransitiveModel M] : Prop :=
  ContinuumGtAleph2In M ∧ ¬ ∃ U, IsPPointIn M U

private def combine {P : ∀ M : Set ZFSet.{0}, [TransitiveModel M] → Prop}
    {φ : ZFFormula} (hs : φ.IsSentence)
    (he : ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], Satisfies M φ ↔ P M)
    (hm : ∃ N : CTM.{0}, P N.carrier ∧ ¬ ∃ U, IsPPointIn N.carrier U) :
    ConsistentWithZFC (P (Set.univ : Set ZFSet.{0}) ∧
      ¬ ∃ U, IsPPointIn (Set.univ : Set ZFSet.{0}) U) :=
  let ψ := exists_noPoint_sentence.choose
  let hψ := exists_noPoint_sentence.choose_spec
  { sentence := φ.and ψ
    isSentence := by
      change max φ.freeBound ψ.freeBound = 0
      rw [hs, show ψ.freeBound = 0 from hψ.1]
      rfl
    faithful := and_congr (he _) (hψ.2 _)
    model := by
      obtain ⟨N, h, hn⟩ := hm
      exact ⟨N, (he _).mpr h, (hψ.2 _).mpr hn⟩ }

/-- Package a model witnessing the small dominating family and no P-points. -/
def smallOfModel (hm : ∃ N : CTM.{0}, SmallDominating N.carrier) :
    ConsistentWithZFC (SmallDominating (Set.univ : Set ZFSet.{0})) :=
  combine (P := DominatingNumberEqAleph1In) isSentence_dominatingNumberEqAleph1Sentence
    (fun _ _ ↦ satisfies_dominatingNumberEqAleph1Sentence_iff) hm

/-- Package a model witnessing the large continuum and no P-points. -/
def largeOfModel (hm : ∃ N : CTM.{0}, LargeContinuum N.carrier) :
    ConsistentWithZFC (LargeContinuum (Set.univ : Set ZFSet.{0})) :=
  combine (P := ContinuumGtAleph2In) isSentence_continuumGtAleph2Sentence
    (fun _ _ ↦ satisfies_continuumGtAleph2Sentence_iff) hm

end TopologyByExample.OpenProblems.Resolved.Silver
