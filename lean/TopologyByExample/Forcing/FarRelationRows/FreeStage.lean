/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.FreeForm
public import TopologyByExample.Forcing.FarRelationRows.Guess
public import TopologyByExample.Forcing.FarRelationRows.Setting
public import TopologyByExample.Forcing.FarRelationRows.SmallCopy
public import TopologyByExample.Forcing.SymmetricSystems.InfPoset
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.CompactPoints.FreeSequence
import TopologyByExample.Forcing.CompactPoints.Small
import TopologyByExample.Forcing.FarRelationRows.InfStage
import TopologyByExample.Forcing.Proper.Basic

/-!
# The iterand which adds free sequences

At a successor stage `α + 1` this iterand is an order which satisfies the isomorphism condition, is
totally proper and adds a free sequence for the relation which is guessed at the stage `α`, if there
is such an order.

* `free_of_poset`: the iterand adds a free sequence if there is a poset of small conditions which
  does so.
* `exists_poset`: there is such a poset after a generic filter for the infinite sets modulo finite
  sets, if there is no free sequence at this moment.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect NamedOrder RowHitting SymmetricSystems

variable {M : CTM.{u}} (B : Book M)

/-- **The iterand which adds free sequences.** -/
def freeChoice : Choice M (Pairs M) where
  form := FreeForm
  par
    | 0 => ZFSet.omega
    | _ => aleph1In M.carrier
  aux β P _ := stageName B β P
  pure := pure_freeForm
  par_mem i := by
    rcases i with _ | i
    exacts [omega_mem, aleph1In_mem]
  X_mem := pairs_mem aleph2In_mem
  X_small := pairs_small
  empty_mem_X := ZFSet.mem_insert _ _
  aux_mem hβ hP _ := stageName_mem B hβ hP
  definable_aux := definable_stageName B
  isName_aux hβ P ho := isName_stageName B P ho hβ

theorem supplies_free_isPicIn : Supplies (freeChoice B).orders.spec fun N Q ↦
    IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q := by
  refine supplies_of_form _ fun β hβ P ho G hG r hX hr hor h ↦ ?_
  rcases h with h | h
  · exact FreeForm.good hX hr hor h
  · exact ⟨isPicIn_trivial h, totallyProper_trivial h⟩

section Stage

variable {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier)
  (ho : P.one = ∅) {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- **The iterand adds a free sequence** if some poset of small conditions does so. -/
theorem free_of_poset (hcc : HasAleph2CC M.carrier P)
    (hs : P.P ⊆ PartitionForcing.Small M.carrier) (hpw : PowerLe (M.extend P hG).carrier)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (h2 : aleph2In (M.extend P hG).carrier = aleph2In M.carrier)
    (Q : ForcingPoset (M.extend P hG).carrier)
    (hQs : Q.P ⊆ PartitionForcing.Small (M.extend P hG).carrier)
    (hQp : IsPicIn (M.extend P hG).carrier Q) (hQt : TotallyProper (M.extend P hG).carrier Q)
    (hQ : ∀ H (hH : IsGeneric Q H), HasFreeSequenceOver (M.extend P hG).carrier
      ((M.extend P hG).extend _ hH).carrier (decodeRel (M.extend P hG).carrier (ZFSet.sUnion β)
        (val G (guessName B (ZFSet.sUnion β) P.P))))
    {H : Set ZFSet.{u}} (hH : IsGeneric ((freeChoice B).orders.stagePoset P ho hG hβ) H) :
    HasFreeSequenceOver (M.extend P hG).carrier ((M.extend P hG).extend _ hH).carrier
      (decodeRel (M.extend P hG).carrier (ZFSet.sUnion β)
        (val G (guessName B (ZFSet.sUnion β) P.P))) := by
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hα : ZFSet.sUnion β ∈ N.carrier := hMN (sUnion_mem hβ)
  have hc := guessName_mem_codes B P ho (sUnion_mem hβ)
  have hY : val G (guessName B (ZFSet.sUnion β) P.P) ∈ N.carrier :=
    ⟨_, guessName_mem B (sUnion_mem hβ) P.P_mem, MillerReflect.code_name P triples_mem hc, rfl⟩
  have hv : val G ((freeChoice B).aux β P.P P.le) = ZFSet.pair (ZFSet.sUnion β)
      (val G (guessName B (ZFSet.sUnion β) P.P)) := val_stageName B (ho ▸ hG.one_mem)
  have key {r : ZFSet.{u}} (hr : r ∈ N.carrier) (hor : IsOrderOn (Pairs M) r) := freeForm_iff N
    (par := (freeChoice B).par) rfl h1.symm (hMN (pairs_mem aleph2In_mem)) hr hor hα hY
  obtain ⟨r, hr, hor, π, C, hp, ht⟩ := exists_copy Q (code_mem_hered hpw Q hQs)
  have hor' : IsOrderOn (pairs (aleph2In M.carrier)) r := by rwa [h2] at hor
  have hex : (freeChoice B).form N.carrier
      (vars r (val G ((freeChoice B).aux β P.P P.le)) (freeChoice B).par) := by
    rw [hv]
    refine (key hr hor').mpr ?_
    revert C hp ht
    generalize pairs_mem (V := N.carrier) aleph2In_mem = hX
    revert hor hX
    rw [h2]
    intro hor hX C hp ht
    refine ⟨⟨hp hQp, ht hQt⟩, fun H hH ↦ ?_⟩
    obtain ⟨H', hH', he⟩ := C.exists_extend hH
    exact he ▸ hQ H' hH'
  have h := form_of_exists (freeChoice B) hβ P ho hcc hs hG ⟨r, hr, hor', hex⟩
  rw [hv] at h
  exact ((key _ _).mp h).2 H hH

end Stage

/-! ### The existence of the poset -/

/-- Models with the same members are equal. -/
theorem ctm_ext {N N' : CTM.{u}} (h : N.carrier = N'.carrier) : N = N' := by
  cases N
  cases N'
  cases h
  rfl

/-- **Existence of the poset.** The model `N'` arises from `N` by adding a generic filter for the
infinite sets modulo finite sets. -/
theorem exists_poset {N N' : CTM.{u}} (hCH : CHIn N.carrier) (hCH' : CHIn N'.carrier)
    {R : ZFSet.{u}} (hR : R ∈ N.carrier) (hRs : R ⊆ ZFSet.prod (reals N.carrier) (reals N.carrier))
    (hf : IsFarOn ZFSet.omega (reals N.carrier) R)
    (hs : IsSplittingFarOn ZFSet.omega (reals N.carrier) R) {U : Set ZFSet.{u}}
    (hU : IsGeneric (infPoset N.carrier) U) (he : N'.carrier = (N.extend _ hU).carrier) :
    (reals N'.carrier = reals N.carrier ∧ aleph1In N'.carrier = aleph1In N.carrier) ∧
      (HasFreeSequenceOver N.carrier N'.carrier R ∨ ∃ Q : ForcingPoset N'.carrier,
        Q.P ⊆ PartitionForcing.Small N'.carrier ∧ IsPicIn N'.carrier Q ∧
          TotallyProper N'.carrier Q ∧ ∀ H (hH : IsGeneric Q H),
            HasFreeSequenceOver N'.carrier (N'.extend _ hH).carrier R) := by
  obtain rfl := ctm_ext he
  have hr := reals_infStage N hU
  have h1 := aleph1In_infStage N hU
  refine ⟨⟨hr, h1⟩, ?_⟩
  obtain ⟨Q, rfl⟩ := exists_points hCH hR hf hs
  obtain ⟨I, S, -, hP, hC⟩ := exists_setting N hU hCH Q
  by_cases hF : NoFree (N.extend _ hU).carrier Q.R
  · have hW := S.supplied hP
    have ht := S.totallyProper hCH' (hC hF) hF hW
    exact .inr ⟨S.poset, S.conds_subset_small hCH' (hr ▸ hRs), S.isPicIn hCH' (hC hF) hF hW, ht,
      fun H hH ↦ S.hasFreeSequenceOver (hC hF) hP hH
        (proper_preserves_aleph1 _ _ ht.isProperIn hH)⟩
  · unfold NoFree at hF
    push Not at hF
    obtain ⟨A, hA, B, hB, h⟩ := hF
    rw [h1, hr] at h
    exact .inl ⟨A, hA, B, hB, h⟩

end TopologyByExample.Forcing.FarRelationRows
