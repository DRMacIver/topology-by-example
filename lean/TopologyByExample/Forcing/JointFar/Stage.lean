/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointFar.Append
public import TopologyByExample.Forcing.ProperIteration.Pic
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.SequentialModels.FreeTransfer
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.FarRelationRows.SmallCopy
import TopologyByExample.Forcing.FarRelationRows.TotallyProper
import TopologyByExample.Forcing.JointFar.FreeSequence
import TopologyByExample.Forcing.JointFar.Fusion
import TopologyByExample.Forcing.JointFar.TameStage
import TopologyByExample.Forcing.ProperIteration.AddTop

/-!
# One poset for all relations of being far

* `exists_stagePoset`: a model of the continuum hypothesis contains a totally proper poset with
  Shelah's isomorphism condition which adds free sequences of length `ω₁` for all splitting
  relations of being far.

The poset is a two-step iteration. The first step is the poset of infinite sets of natural numbers
modulo finite sets. The second step is the joint poset for the relations which have no free sequence
yet, or the trivial poset if there are none.

This file was written by Claude (Anthropic's AI model) and refactored by Codex (OpenAI's
AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset SymmetricSystems ProperIteration RowHitting

/-- The poset frees the splitting relations of being far which belong to a smaller model. -/
private def Frees (N K : CTM.{u}) (Q : ForcingPoset K.carrier) : Prop :=
  ∀ R ∈ N.carrier, R ⊆ ZFSet.prod (realsIn N.carrier) (realsIn N.carrier) →
    IsFarOn ZFSet.omega (realsIn N.carrier) R → IsSplittingFarOn ZFSet.omega (realsIn N.carrier) R →
      ∀ H (hH : IsGeneric Q H), HasFreeSequenceOver N.carrier (K.extend Q hH).carrier R

/-- The second step. -/
private theorem exists_second {N : CTM.{u}} (hCH : CHIn N.carrier) {U : Set ZFSet.{u}}
    (hU : IsGeneric (infPoset N.carrier) U) : ∃ Q : ForcingPoset (N.extend _ hU).carrier,
      Q.one = ∅ ∧ IsPicIn (N.extend _ hU).carrier Q ∧ TotallyProper (N.extend _ hU).carrier Q ∧
        Frees N (N.extend _ hU) Q := by
  let K := N.extend _ hU
  have h1 : aleph1In K.carrier = aleph1In N.carrier := aleph1In_infStage N hU
  have hr : realsIn K.carrier = realsIn N.carrier := reals_infStage N hU
  -- the relations which have a free sequence already
  have hold {Q : ForcingPoset K.carrier} {R : ZFSet.{u}} (hR : ¬ NoFree K.carrier R)
      {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
      HasFreeSequenceOver N.carrier (K.extend Q hH).carrier R := by
    unfold NoFree at hR
    push Not at hR
    obtain ⟨A, hA, B, hB, h⟩ := hR
    rw [h1, hr] at h
    exact HasFreeSequenceOver.mono (L := K.carrier) ⟨A, hA, B, hB, h⟩
      (subset_genericExtension _ hU.one_mem) (subset_genericExtension _ hH.one_mem) fun _ h ↦ h
  have hfar {R} (hR : R ∈ N.carrier) (hs : R ⊆ ZFSet.prod (realsIn N.carrier) (realsIn N.carrier))
      (hf : IsFarOn ZFSet.omega (realsIn N.carrier) R)
      (hsp : IsSplittingFarOn ZFSet.omega (realsIn N.carrier) R) (hn : NoFree K.carrier R) :
      R ∈ farRels N.carrier K.carrier := mem_farRels.mpr ⟨⟨hR, hf⟩, hs, hsp, hn⟩
  by_cases hne : ∃ R, R ∈ farRels N.carrier K.carrier
  · obtain ⟨k, L⟩ := exists_ultraList hCH
    obtain ⟨B, hB⟩ := exists_isTower N hU hCH
    have T := hB.tame hCH L hne
    have h0 : ∅ ∉ T.poset.P := fun h ↦ by
      obtain ⟨x, -, y, -, h⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset
        (show ∅ ∈ jconds _ _ _ _ _ from h))
      exact pair_ne_empty _ _ h.symm
    refine ⟨addTop T.poset h0, rfl, isPicIn_addTop T.isPicIn, totallyProper_addTop T.totallyProper,
      fun R hR hs hf hsp H hH ↦ ?_⟩
    by_cases hn : NoFree K.carrier R
    · obtain ⟨H', hH', he⟩ := exists_generic_of_addTop hH
      have h := T.hasFreeSequenceOver (hfar hR hs hf hsp hn) hH'
        (proper_preserves_aleph1 K _ T.totallyProper.isProperIn hH')
      rw [he]
      unfold HasFreeSequenceOver at h ⊢
      change ∃ A ∈ _, ∃ B ∈ _,
        IsFreeSequenceOn _ (aleph1In K.carrier) (realsIn K.carrier) _ _ _ _ at h
      rwa [h1, hr] at h
    · exact hold hn hH
  · obtain ⟨Q, ho, hpic, ht⟩ := exists_trivial_pic K.carrier
    exact ⟨Q, ho, hpic, ht,
      fun R hR hs hf hsp H hH ↦ hold (fun hn ↦ hne ⟨R, hfar hR hs hf hsp hn⟩) hH⟩

private theorem empty_notMem_infs {V : Set ZFSet.{u}} [TransitiveModel V] : ∅ ∉ (infPoset V).P :=
  fun h ↦ let ⟨n, hn, _⟩ := (mem_infs.mp h).2.2 _ ZFSet.omega_zero
    ZFSet.notMem_empty n hn

/-- **One poset for all relations of being far.** A model of the continuum hypothesis contains a
totally proper poset with Shelah's isomorphism condition which adds free sequences of length `ω₁`
for all splitting relations of being far. -/
theorem exists_stagePoset (N : CTM.{u}) (hCH : CHIn N.carrier) :
    ∃ Q : ForcingPoset N.carrier, Q.one = ∅ ∧ IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q ∧
      ∀ R ∈ N.carrier,
        R ⊆ ZFSet.prod (powersetIn N.carrier ZFSet.omega) (powersetIn N.carrier ZFSet.omega) →
        IsFarOn ZFSet.omega (powersetIn N.carrier ZFSet.omega) R →
        IsSplittingFarOn ZFSet.omega (powersetIn N.carrier ZFSet.omega) R →
          ∀ H (hH : IsGeneric Q H), HasFreeSequenceOver N.carrier (N.extend Q hH).carrier R := by
  have hP := realsIn_mem (V := N.carrier)
  let I := addTop (infPoset N.carrier) empty_notMem_infs
  have hI : TotallyProper N.carrier I :=
    totallyProper_addTop (totallyProper_of_isCountablyClosedIn infPoset_isCountablyClosed)
  -- the relations
  let F := ZFSet.sep (fun R ↦ IsFarOn ZFSet.omega (realsIn N.carrier) R ∧
    IsSplittingFarOn ZFSet.omega (realsIn N.carrier) R)
    (powersetIn N.carrier (ZFSet.prod (realsIn N.carrier) (realsIn N.carrier)))
  have hPP := prod_mem hP hP
  have hF : F ∈ N.carrier := by
    refine sep_mem_of_definable ?_ (powersetIn_mem hPP)
    unfold IsFarOn IsSplittingFarOn
    zfdef
  obtain ⟨Q, ho, hp, ht, h⟩ := append_free (P := I) rfl (isPicIn_addTop isPicIn_infPoset) hI hF
    fun G hG ↦ by
      obtain ⟨U, hU, he⟩ := exists_generic_of_addTop hG
      rw [he]
      obtain ⟨Q, hQo, hQ1, hQ2, hQ3⟩ := exists_second hCH hU
      refine ⟨Q, hQo, hQ1, hQ2, fun R hR ↦ ?_⟩
      obtain ⟨hR, hRf, hRs⟩ := ZFSet.mem_sep.mp hR
      obtain ⟨hRN, hRP⟩ := (mem_powersetIn hPP).mp hR
      exact hQ3 R hRN hRP hRf hRs
  exact ⟨Q, ho, hp, ht, fun R hR hRP hRf hRs H hH ↦
    (h H hH).2 R (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hPP).mpr ⟨hR, hRP⟩, hRf, hRs⟩)⟩

end TopologyByExample.Forcing.FarRelationRows.Joint
