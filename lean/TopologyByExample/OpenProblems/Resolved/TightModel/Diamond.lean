/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.DiamondCoding

/-!
# The certificate for higher diamond

This is exactly the countable-cofinality version with ordinal labels.
The unrestricted diamond preserved by small forcing suffices to satisfy
its sentence.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.HighDiamond


open Set Cardinal TightReflection

private theorem two_lt {κ : Cardinal.{0}} :
    aleph2In (Set.univ : Set ZFSet.{0}) ∈ κ.ord.toZFSet ↔ ℵ_ 2 < κ := by
  rw [aleph2In_univ, Ordinal.toZFSet_mem_toZFSet_iff, ← ord_aleph, ord_lt_ord]

/-- The interpretation in the universe is the higher diamond used for
stationary separation in the topological induction. -/
theorem univ_iff : HigherIn (Set.univ : Set ZFSet.{0}) ↔ HigherDiamond := by
  constructor
  · intro h κ hκ hr S hs hlim
    have hk := (aleph0_le_aleph 2).trans_lt hκ
    have hreg := isRegularUncountableIn_univ_iff.mpr ⟨κ, hk, hr, rfl⟩
    apply BitDiamond.labels hk hr
    apply (guesses_iff hk).mp
    refine h _ (mem_univ _) hreg (two_lt.mpr hκ) _ (mem_univ _)
      ((isStationaryInAt_univ_iff hk).mpr hs) fun a ha ↦ ?_
    obtain ⟨x, hx, rfl⟩ := mem_setEquivSubset.mp ha
    exact approach_iff.mpr (hlim x hx)
  intro h k _ hr ht S _ hs hl
  obtain ⟨κ, hk, hreg, rfl⟩ := isRegularUncountableIn_univ_iff.mp hr
  let A := (setEquivSubset κ.ord).symm ⟨S, hs.1⟩
  have he : (setEquivSubset κ.ord A).val = S := coe_setEquivSubset_symm _
  have ha : IsStationary A := by
    apply (isStationaryInAt_univ_iff hk).mp
    rwa [he]
  have hlim : ∀ a ∈ A, CountableLimit a :=
    fun a h ↦ approach_iff.mp (hl _ (mem_setEquivSubset_symm.mp h))
  exact he ▸ (guesses_iff hk).mpr (h κ (two_lt.mp ht) hreg A ha hlim).bits

/-- A standalone certificate, using the constructible model. -/
def consistent : ConsistentWithZFC HigherDiamond where
  sentence := sentence_exists.choose
  isSentence := sentence_exists.choose_spec.1
  faithful := (sentence_exists.choose_spec.2 _).trans univ_iff
  model := by
    obtain ⟨M, h⟩ := exists_ctm_axL.{0}
    exact ⟨M, (sentence_exists.choose_spec.2 _).mpr (of_constructible h).restricted⟩

/-- The certificate's sentence holds in any model with the stronger,
unrestricted form of higher diamond. -/
theorem satisfies {V : Set ZFSet.{0}} [TransitiveModel V] (h : AboveTwo V) :
    Satisfies V consistent.sentence :=
  (sentence_exists.choose_spec.2 _).mpr h.restricted

end TopologyByExample.Forcing.HighDiamond
