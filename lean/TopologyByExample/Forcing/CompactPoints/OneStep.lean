/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.DescendStage
public import TopologyByExample.Forcing.CompactPoints.Family
public import TopologyByExample.Forcing.CompactPoints.FreeSequence
public import TopologyByExample.Forcing.CompactPoints.Proper
public import TopologyByExample.Forcing.FarRelationRows.SmallCopy
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.CompactPoints.Small

/-!
# Two totally proper posets which add a free sequence

* `GoodPoset N Q`: the poset `Q` has small conditions, satisfies the isomorphism condition and is
  totally proper.
* `Omits.exists_step`: if a sequentially compact family omits the point of an ultrafilter in a model
  of the continuum hypothesis, then there is a good poset after which there is a second good poset
  which adds a free sequence for the relation of being far.
* `Omits.lift`: these hypotheses pass to larger models with the same sets of natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel TreePoset FarRelationRows ProperIteration NamedOrder

/-- The poset `Q` has conditions of hereditary size at most `ℵ₁`, satisfies the isomorphism
condition and is totally proper. -/
structure GoodPoset (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop where
  /-- The conditions are small. -/
  small : Q.P ⊆ PartitionForcing.Small N.carrier
  /-- The isomorphism condition. -/
  pic : IsPicIn N.carrier Q
  /-- The poset is totally proper. -/
  totallyProper : RowHitting.TotallyProper N.carrier Q

/-- The poset with one condition is good, and it is small. -/
theorem exists_goodPoset (N : CTM.{u}) : ∃ Q : ForcingPoset N.carrier, GoodPoset N Q ∧
    HasInjectionIn N.carrier Q.P (aleph1In N.carrier) := by
  have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have hX : ({∅} : ZFSet.{u}) ∈ N.carrier := singleton_mem (empty_mem _)
  have hr : trivialOrder.{u} ∈ N.carrier := singleton_mem (pair_mem (empty_mem _) (empty_mem _))
  let Q := orderPoset hX hr (isOrderOn_trivialOrder h0)
  refine ⟨Q, ⟨fun p hp ↦ ?_, isPicIn_trivial rfl, totallyProper_trivial rfl⟩,
    hasInjectionIn_of_subset Q.P_mem fun p hp ↦ ?_⟩
  · exact eq_empty_of_trivial rfl p hp ▸ PartitionForcing.small_empty
  · exact eq_empty_of_trivial rfl p hp ▸ omega_subset_aleph1In ZFSet.omega_zero

variable {R F z : ZFSet.{u}}

/-- **Two steps.** Let `N` be a model of the continuum hypothesis in which a sequentially compact
family omits the point of an ultrafilter. There is a good poset with at most `ℵ₁` conditions such
that each extension by it contains a good poset which adds a free sequence for the relation of being
far. -/
theorem Omits.exists_step {N : CTM.{u}} (S : Omits N.carrier R F z) (hCH : CHIn N.carrier)
    (hRs : R ⊆ ZFSet.prod (realsIn N.carrier) (realsIn N.carrier)) :
    ∃ Q : ForcingPoset N.carrier, GoodPoset N Q ∧
      HasInjectionIn N.carrier Q.P (aleph1In N.carrier) ∧ ∀ G (hG : IsGeneric Q G),
        ∃ Q' : ForcingPoset (N.extend Q hG).carrier, GoodPoset (N.extend Q hG) Q' ∧
          ∀ H (hH : IsGeneric Q' H),
            HasFreeSequenceOver N.carrier ((N.extend Q hG).extend Q' hH).carrier R := by
  by_cases hF : NoFree N.carrier R
  swap
  · -- there is a free sequence already
    unfold NoFree at hF
    push Not at hF
    obtain ⟨A, hA, B, hB, h⟩ := hF
    obtain ⟨Q, hQ, hQc⟩ := exists_goodPoset N
    refine ⟨Q, hQ, hQc, fun G hG ↦ ?_⟩
    obtain ⟨Q', hQ', -⟩ := exists_goodPoset (N.extend Q hG)
    have h' : HasFreeSequenceOver N.carrier N.carrier R := ⟨A, hA, B, hB, h⟩
    exact ⟨Q', hQ', fun H hH ↦ h'.mono subset_rfl
      ((subset_genericExtension Q hG.one_mem).trans (subset_genericExtension Q' hH.one_mem))
        subset_rfl⟩
  obtain ⟨k, z', T, hz, hzu, haway⟩ := S.exists_pointList hCH
  have hcl := descend_isCountablyClosed T hz hzu hF
  refine ⟨descend T hz hzu, ⟨fun c hc ↦ ?_, descend_isPicIn T hz hzu hF,
    descend_totallyProper T hz hzu hF⟩, closers_small hCH hz T, fun G hG ↦ ?_⟩
  · obtain ⟨hc, hs, hcc, -⟩ := (mem_closers aleph1In_mem).mp hc
    have h1 := aleph1In_mem (M := N.carrier)
    exact PartitionForcing.small_of_subset hc (fun ξ hξ ↦ PartitionForcing.small_trans
      (ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In aleph1In_mem_aleph2In)
        (hs hξ)) (hasInjectionIn_trans hc omega_mem h1 hcc
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  have h1 : aleph1In (N.extend _ hG).carrier = aleph1In N.carrier :=
    countablyClosed_aleph1In_eq N _ hcl hG
  have hr : realsIn (N.extend _ hG).carrier = realsIn N.carrier :=
    countablyClosed_powersetIn_omega_eq N _ hcl hG
  have hsub := subset_genericExtension (descend T hz hzu) hG.one_mem
  obtain ⟨I, P, hCH', hC, hP, hW⟩ := exists_pointSetting hCH T hz hzu haway hF hG
  by_cases hF' : NoFree (N.extend _ hG).carrier R
  · have ht := P.totallyProper hCH' hC hF' hW
    refine ⟨P.poset, ⟨P.conds_subset_small hCH' (hr.symm ▸ hRs), P.isPicIn hCH' hC hF' hW, ht⟩,
      fun H hH ↦ ?_⟩
    have h := P.hasFreeSequenceOver hC hP hH (proper_preserves_aleph1 _ _ ht.isProperIn hH)
    unfold HasFreeSequenceOver at h ⊢
    rwa [h1, show powersetIn (N.extend _ hG).carrier ZFSet.omega = _ from hr] at h
  · unfold NoFree at hF'
    push Not at hF'
    obtain ⟨A, hA, B, hB, h⟩ := hF'
    rw [h1, hr] at h
    obtain ⟨Q', hQ', -⟩ := exists_goodPoset (N.extend _ hG)
    have h' : HasFreeSequenceOver N.carrier (N.extend _ hG).carrier R := ⟨A, hA, B, hB, h⟩
    exact ⟨Q', hQ', fun H hH ↦ h'.mono hsub (subset_genericExtension Q' hH.one_mem) subset_rfl⟩

/-- **Larger models.** The hypotheses pass to larger models with the same sets of natural
numbers. -/
theorem Omits.lift {V V' : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel V']
    (S : Omits V R F z) (hV : V ⊆ V') (hr : realsIn V' = realsIn V) : Omits V' R F z := by
  have hω := omega_mem (M := V)
  have hω' := omega_mem (M := V')
  refine ⟨⟨hV S.rel_mem, hr ▸ S.far⟩, hV S.fam_mem, hr ▸ S.fam_ultra, hr ▸ ⟨S.compact.1,
    fun s hs ↦ ?_⟩, hV S.set_mem, hr ▸ S.set_ultra, hr ▸ S.not_point⟩
  -- a set of pairs of natural numbers belongs to the smaller model
  obtain ⟨e, he, hef, hei⟩ : HasInjectionIn V (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega :=
    isCountableIn_prod hω hω isCountableIn_omega isCountableIn_omega
  have heV := hV he
  let c := ZFSet.sep (fun m ↦ ∃ q ∈ s, ZFSet.pair q m ∈ e) ZFSet.omega
  have hd : Definable1 V' fun m ↦ ∃ q ∈ s, ZFSet.pair q m ∈ e :=
    .bex' (.const hs) (.mem' (.pair (.var 0) (.var 1)) (.const heV))
  have hc : c ∈ realsIn V := hr ▸ mem_reals.mpr ⟨sep_mem_of_definable hd hω', ZFSet.sep_subset⟩
  have hcV := (mem_reals.mp hc).1
  have hd' : Definable2 V fun n m ↦ ∃ l ∈ c, ZFSet.pair (ZFSet.pair n m) l ∈ e :=
    .bex' (.const hcV) (.mem' (.pair (.pair (.var 1) (.var 2)) (.var 0)) (.const he))
  have hs' {n m} (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) :
      ZFSet.pair n m ∈ ZFSet.pairSep (fun n m ↦ ∃ l ∈ c, ZFSet.pair (ZFSet.pair n m) l ∈ e)
        ZFSet.omega ZFSet.omega ↔ ZFSet.pair n m ∈ s := by
    have hq := ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩
    refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨-, -, l, hl, hle⟩
      obtain ⟨hl, q, hq', h⟩ := ZFSet.mem_sep.mp hl
      exact hei _ hq _ (ZFSet.pair_mem_prod.mp (hef.1 h)).1 l hl hle h ▸ hq'
    · obtain ⟨l, hl, -⟩ := hef.2 _ hq
      exact ⟨hn, hm, l, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hef.1 hl)).2, _, h, hl⟩, hl⟩
  obtain ⟨b, hb, hbu, x, hx, h⟩ := S.compact.2 _ (pairSep_mem hd' hω hω)
  refine ⟨b, hb, hbu, x, hx, fun A hA B hB hAB hxA ↦ ?_⟩
  obtain ⟨l, hl, h⟩ := h A hA B hB hAB hxA
  exact ⟨l, hl, fun n hn hln t ht htm ↦ h n hn hln t ht fun m hm ↦
    (htm m hm).trans (hs' (sub_omega hb hn) hm).symm⟩

end TopologyByExample.Forcing.CompactPoints
