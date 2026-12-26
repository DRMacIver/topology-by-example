/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Pic
public import TopologyByExample.Forcing.SequentialModels.FreeTransfer
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.FarRelationRows.FreeForm
import TopologyByExample.Forcing.FarRelationRows.SmallCopy
import TopologyByExample.Forcing.FarRelationRows.TotallyProper
import TopologyByExample.Forcing.SequentialModels.CodedOrder
import TopologyByExample.Forcing.JointFar.TameStage
import TopologyByExample.Forcing.ProperIteration.AddTop
import TopologyByExample.Forcing.JointFar.FreeSequence
import TopologyByExample.Forcing.Iteration.NamedPoset
import TopologyByExample.Forcing.ProperIteration.TwoStep
import TopologyByExample.Forcing.ProperTreeAxiom.NamedKeeping

/-!
# One poset for all relations of being far

* `exists_stagePoset`: a model of the continuum hypothesis contains a totally proper poset with
  Shelah's isomorphism condition which adds free sequences of length `ω₁` for all splitting
  relations of being far.

The poset is a two-step iteration. The first step is the poset of infinite sets of natural numbers
modulo finite sets. The second step is the joint poset for the relations which have no free sequence
yet, or the trivial poset if there are none.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset SymmetricSystems ProperIteration RowHitting NamedOrder
  CanjarIteration

/-- The poset frees the splitting relations of being far which belong to a smaller model. -/
private def Frees (N K : CTM.{u}) (Q : ForcingPoset K.carrier) : Prop :=
  ∀ R ∈ N.carrier, R ⊆ ZFSet.prod (reals N.carrier) (reals N.carrier) →
    IsFarOn ZFSet.omega (reals N.carrier) R → IsSplittingFarOn ZFSet.omega (reals N.carrier) R →
      ∀ H (hH : IsGeneric Q H), HasFreeSequenceOver N.carrier (K.extend Q hH).carrier R

/-- The second step. -/
private theorem exists_second {N : CTM.{u}} (hCH : CHIn N.carrier) {U : Set ZFSet.{u}}
    (hU : IsGeneric (infPoset N.carrier) U) : ∃ Q : ForcingPoset (N.extend _ hU).carrier,
      Q.one = ∅ ∧ IsPicIn (N.extend _ hU).carrier Q ∧ TotallyProper (N.extend _ hU).carrier Q ∧
        Frees N (N.extend _ hU) Q := by
  let K := N.extend _ hU
  have h1 : aleph1In K.carrier = aleph1In N.carrier := aleph1In_infStage N hU
  have hr : reals K.carrier = reals N.carrier := reals_infStage N hU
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
  have hfar {R} (hR : R ∈ N.carrier) (hs : R ⊆ ZFSet.prod (reals N.carrier) (reals N.carrier))
      (hf : IsFarOn ZFSet.omega (reals N.carrier) R)
      (hsp : IsSplittingFarOn ZFSet.omega (reals N.carrier) R) (hn : NoFree K.carrier R) :
      R ∈ farRels N.carrier K.carrier := mem_farRels.mpr ⟨⟨hR, hf⟩, hs, hsp, hn⟩
  by_cases hne : ∃ R, R ∈ farRels N.carrier K.carrier
  · obtain ⟨k, L⟩ := exists_ultraList hCH
    obtain ⟨B, hB⟩ := exists_isTower N hU hCH
    have T := hB.tame hCH L hne
    have h0 : ∅ ∉ T.poset.P := fun h ↦ by
      obtain ⟨x, -, y, -, h⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset
        (show ∅ ∈ jconds _ _ _ _ _ from h))
      exact pair_ne_empty h.symm
    refine ⟨addTop T.poset h0, rfl, isPicIn_addTop T.isPicIn, totallyProper_addTop T.totallyProper,
      fun R hR hs hf hsp H hH ↦ ?_⟩
    by_cases hn : NoFree K.carrier R
    · obtain ⟨H', hH', he⟩ := exists_generic_of_addTop hH
      have h := T.hasFreeSequenceOver (hfar hR hs hf hsp hn) hH'
        (proper_preserves_aleph1 K _ T.totallyProper.isProperIn hH')
      rw [he]
      unfold HasFreeSequenceOver at h ⊢
      change ∃ A ∈ _, ∃ B ∈ _,
        IsFreeSequenceOn _ (aleph1In K.carrier) (reals K.carrier) _ _ _ _ at h
      rwa [h1, hr] at h
    · exact hold hn hH
  · have hX : ({∅} : ZFSet.{u}) ∈ K.carrier := singleton_mem (empty_mem _)
    have hr₀ : trivialOrder ∈ K.carrier := singleton_mem (pair_mem (empty_mem _) (empty_mem _))
    have ho := isOrderOn_trivialOrder (ZFSet.mem_singleton.mpr rfl : ∅ ∈ ({∅} : ZFSet.{u}))
    exact ⟨orderPoset hX hr₀ ho, rfl, isPicIn_trivial rfl, totallyProper_trivial rfl,
      fun R hR hs hf hsp H hH ↦ hold (fun hn ↦ hne ⟨R, hfar hR hs hf hsp hn⟩) hH⟩

/-- The formula for the second step. The variable `2` is a set of triples as in `HasFreeF`. -/
private def SecondF (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  PicF T (ρ 0) (ρ 1) ∧ TotF T (ρ 0) (ρ 1) ∧
    ∀ x ∈ T, x ∈ ρ 2 → freePsi T (envCons (ρ 0) (envCons (ρ 1) fun _ ↦ x))

private theorem pure_secondF : PureFormula SecondF.{u} := by
  have hpsi : PureFormula (freePsi.{u}) :=
    (modelFormula_forcedF.{u} (pure_hasFreeF.{u}).exists_formula.choose 0 1 2).choose_spec.1
  refine .and (pure_picF 0 1) (.and (pure_totF 0 1) (pure_all (.imp
    (PureDelta0.mem 0 3).toPureFormula ?_)))
  refine (hpsi.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun T _ ρ _ ↦ ?_
  refine Iff.of_eq (congrArg _ (funext fun i ↦ ?_))
  rcases i with _ | _ | i <;> rfl

private theorem empty_notMem_infs {V : Set ZFSet.{u}} [TransitiveModel V] : ∅ ∉ (infPoset V).P :=
  fun h ↦ let ⟨n, hn, _⟩ := (mem_infs.mp h).2.2 _ ZFSet.omega_zero
    ZFSet.notMem_empty n hn

private theorem isPicIn_infPoset {V : Set ZFSet.{u}} [TransitiveModel V] :
    IsPicIn V (infPoset V) := by
  refine isPicIn_of_countable (totallyProper_of_isCountablyClosedIn
    infPoset_isCountablyClosed).isProperIn fun a ha ↦ ?_
  have ha := infs_sub (show a ∈ infs V from ha)
  exact subset_mem_heredCardLtIn_of_mem aleph1In_mem isCardinalIn_aleph1In (trans reals_mem ha)
    (omega_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In omega_mem_aleph1In) (sub_omega ha)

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
  have h1 := aleph1In_mem (M := N.carrier)
  have hP := reals_mem (V := N.carrier)
  let I := addTop (infPoset N.carrier) empty_notMem_infs
  have hI : TotallyProper N.carrier I :=
    totallyProper_addTop (totallyProper_of_isCountablyClosedIn infPoset_isCountablyClosed)
  -- the relations
  let o := ZFSet.pair (aleph1In N.carrier) (reals N.carrier)
  have ho : o ∈ N.carrier := pair_mem h1 hP
  let F := ZFSet.sep (fun R ↦ IsFarOn ZFSet.omega (reals N.carrier) R ∧
    IsSplittingFarOn ZFSet.omega (reals N.carrier) R)
    (powersetIn N.carrier (ZFSet.prod (reals N.carrier) (reals N.carrier)))
  have hPP := prod_mem hP hP
  have hF : F ∈ N.carrier := by
    refine sep_mem_of_definable ?_ (powersetIn_mem hPP)
    unfold IsFarOn IsSplittingFarOn
    zfdef
    exact CccPrecaliber.defTerm_union (.var _) (.var _)
  let X := ZFSet.prod {o} F
  have hX : X ∈ N.carrier := prod_mem (singleton_mem ho) hF
  -- the name for the second step
  obtain ⟨D, -, -, hD⟩ := exists_forcedPoset pure_secondF.{u} I (c := fun _ ↦ check I.one X)
    (fun _ ↦ check_mem I.one_mem hX) (fun _ ↦ isName_check I.one_mem_P _) fun G hG ↦ by
      obtain ⟨U, hU, he⟩ := exists_generic_of_addTop hG
      rw [he]
      obtain ⟨Q, hQo, hQ1, hQ2, hQ3⟩ := exists_second hCH hU
      refine ⟨Q, hQo, (picF_iff Q).mpr hQ1, (totF_iff Q).mpr hQ2, fun x hx hxX ↦ ?_⟩
      change x ∈ val G (check I.one X) at hxX
      rw [val_check hG.one_mem] at hxX
      obtain ⟨o', ho', R, hR, rfl⟩ := ZFSet.mem_prod.mp hxX
      obtain rfl := ZFSet.mem_singleton.mp ho'
      obtain ⟨hR, hRf, hRs⟩ := ZFSet.mem_sep.mp hR
      obtain ⟨hRN, hRP⟩ := (mem_powersetIn hPP).mp hR
      refine (freePsi_iff _ Q hQo hx).mpr fun H hH ↦ ?_
      have hs := (subset_genericExtension _ hU.one_mem).trans (subset_genericExtension Q hH.one_mem)
      exact (hasFreeF_iff (T := ((N.extend _ hU).extend Q hH).carrier) (hs h1) (hs hP)
        (hs hRN)).mpr (hQ3 R hRN hRP hRf hRs H hH)
  have hD1 (G) (hG : IsGeneric I G) : IsPicIn (N.extend I hG).carrier (D.eval hG) :=
    (picF_iff _).mp (hD G hG).2.1
  have hD2 (G) (hG : IsGeneric I G) : TotallyProper (N.extend I hG).carrier (D.eval hG) :=
    (totF_iff _).mp (hD G hG).2.2.1
  have hpic : IsPicIn N.carrier (twoStepPoset N I D) :=
    twoStep_isPicIn rfl (isPicIn_addTop isPicIn_infPoset) hD1
  have h0 : ∅ ∉ (twoStepPoset N I D).P := fun h ↦ by
    obtain ⟨x, -, y, -, h⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset (show ∅ ∈ twoStepP N I D from h))
    exact pair_ne_empty h.symm
  refine ⟨addTop _ h0, rfl, isPicIn_addTop hpic,
    totallyProper_addTop (twoStep_totallyProper hI hD2 hpic.proper), fun R hR hRP hRf hRs H hH ↦ ?_⟩
  obtain ⟨H', hH', he⟩ := exists_generic_of_addTop hH
  obtain ⟨hG, hK⟩ := twoStep_generic_split N I D hH'
  rw [he, ← extend_twoStep_eq hH' hG hK]
  have hsub : N.carrier ⊆ (N.extend I hG).carrier := subset_genericExtension _ hG.one_mem
  have hxX : ZFSet.pair o R ∈ X := ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl,
    ZFSet.mem_sep.mpr ⟨(mem_powersetIn hPP).mpr ⟨hR, hRP⟩, hRf, hRs⟩⟩
  have hx := hsub (pair_mem ho hR)
  have h := (hD _ hG).2.2.2 _ hx (by
    change _ ∈ val _ (check I.one X)
    rwa [val_check hG.one_mem])
  have hs := hsub.trans (subset_genericExtension _ hK.one_mem)
  exact (hasFreeF_iff (T := ((N.extend I hG).extend _ hK).carrier) (hs h1) (hs hP) (hs hR)).mp
    ((freePsi_iff _ _ (hD _ hG).1 hx).mp h _ hK)

end TopologyByExample.Forcing.FarRelationRows.Joint
