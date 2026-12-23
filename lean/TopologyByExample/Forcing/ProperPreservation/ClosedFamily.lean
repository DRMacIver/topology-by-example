/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.FixedSuccessor
public import TopologyByExample.Forcing.ProperPreservation.Decided
import all TopologyByExample.Forcing.SouslinFree.Countable.Family
import all TopologyByExample.Forcing.PartitionForcing.Iterate

/-!
# Families of closed sets in countable support iterations

Let `e` and `r` be relations between natural numbers in the ground model, and let `F` be a family
in the ground model which consists of sets closed under `r` and catches the rows of `e`. A countable
support iteration of proper posets keeps this property of `F` if every iterand preserves the sets
closed under `r`. Such an iterand need not preserve other sets.

The argument adapts the proof for the hitting sets of the Laver model written by Codex (OpenAI's AI
model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel RowHitting PPointLimit PartitionForcing
open LaverHitting (exists_parameters)
open LaverHitting.Successor (stage)

variable {M : CTM.{u}} {κ α e r F : ZFSet.{u}} {S : CSIterSpec M κ}

/-- All generic sets for stage zero are the same. -/
private theorem generic_zero (h : ∅ ∈ insert κ κ) {K : Set ZFSet.{u}}
    (hK : IsGeneric (P S h) K) : K = {∅} := by
  ext p
  refine ⟨fun hp ↦ stage_zero (hK.subset hp), ?_⟩
  rintro rfl
  exact hK.one_mem

/-- **Families of closed sets.** A countable support iteration of proper posets which preserve the
sets closed under `r` keeps every family of such sets in the ground model which catches the rows
of `e`. -/
theorem catchesRows_iterate_on (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (he : e ∈ M.carrier) (hr : r ∈ M.carrier) (hne : NonemptyRows e)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      RowPreservingOn (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) e r)
    (hα : α ∈ insert κ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G)
    (hF : F ∈ M.carrier) (hFc : ∀ B ∈ F, ClosedUnder r B)
    (hh : CatchesRows M.carrier ZFSet.omega e F) :
    CatchesRows (M.extend _ hG).carrier ZFSet.omega e F := by
  have h0 := zero_mem_stages S
  have h0α : (∅ : ZFSet.{u}) ⊆ α := ZFSet.empty_subset _
  let P := csIterPoset M S h0
  let Q := csIterPoset M S hα
  have hE : constTable e ∈ M.carrier := prod_mem (singleton_mem (empty_mem _)) he
  have hσ : check Q.one F ∈ M.carrier := check_mem Q.one_mem hF
  have hnσ : IsName Q.P (check Q.one F) := isName_check Q.one_mem_P _
  have hvσ {K : Set ZFSet.{u}} (hK : IsGeneric Q K) : val K (check Q.one F) = F :=
    val_check hK.one_mem F
  intro D hD htests
  obtain ⟨δ, hd, hnd, rfl⟩ := hD
  by_contra hfail
  obtain ⟨p, hpG, hbad⟩ := localize
    (R := fun _ w e F D _ ↦ Sequence w e D ∧ ¬ ∃ B ∈ F, MeetsAll w D B) hG he hσ hnσ hd hnd
    hσ hnσ ((def_sequence 3 4 1).and (PureDelta0.bex 0 (def_meetsAll 4 2 0)).not).toPureFormula
      ⟨htests, by rwa [hvσ hG]⟩
  -- Put the relations into the submodel together with the name for the sequence.
  obtain ⟨θ, N, h⟩ := exists_parameters M P Q (csIter_mem_M S h0) (hG.subset hpG)
    (pair_mem hd (pair_mem hE hr))
  have hw := h.regular.1.1.isTransitive.mem_trans omega_mem_aleph1In h.large
  obtain ⟨hdN, hEN⟩ := elemSubmodel_pair_proj_mem h.mem h.regular h.elem.2.2 h.name
  obtain ⟨hEN, hrN⟩ := elemSubmodel_pair_proj_mem h.mem h.regular h.elem.2.2 hEN
  have hP := csIter_isProper_of_shelahIH S h0 (csIter_shelah_extension S hproper h0)
  obtain ⟨q, hq, hqp, hgen⟩ := hP θ h.mem h.regular h.large h.prefixPower N h.elem
    h.prefixSet h.prefixOrder _ (res_mem h0 (hG.subset hpG)) h.restriction
  -- A member of the family meets all suitable sets of the submodel.
  obtain ⟨L, hL, hqL⟩ := exists_generic M P hq
  obtain ⟨B, hB, hit⟩ := CatchesRows.countable (V := (M.extend P hL).carrier)
    ((extend_zero h0 hL).symm ▸ hh) (subset_genericExtension P hL.one_mem he) hne
    (genericSubmodel_mem P h.elem.1 hL) (genericSubmodel_isCountableIn P h.elem.1 h.elem.2.1 hL)
  have hBM := trans hF hB
  have hτ : check (∅ : ZFSet.{u}) B ∈ M.carrier := check_mem (empty_mem _) hBM
  have hrows : Rows S h0 N (constTable e) := by
    refine ⟨hEN, fun c m i hc ↦ by
      rw [(pair_constTable.mp hc).1]; exact P.one_mem_P, fun R hR m hm ↦ ?_⟩
    obtain ⟨i, hi, hie⟩ := hne.2 m hm
    exact ⟨i, hi, R, .refl hR, _, P.one_mem_P, P.le_one R hR, pair_constTable.mpr ⟨rfl, hie⟩⟩
  have hext : At.ExtendsAt M S (constTable e) r (check ∅ B) hα :=
    At.conditionalExtension_of_rows S hproper hlim (fun γ hγ K hK e' hev ↦ by
      rw [evaluates_constTable hne hK.one_mem hev, val_check (show ∅ ∈ K from hK.one_mem)]
      exact hrow γ hγ K hK B (subset_genericExtension _ hK.one_mem hBM) (hFc B hB)) hα
  obtain ⟨s, ⟨hsq, hng, hs⟩, hkeep⟩ := hext h.mem h.regular h.large h.power h.elem
    h.fullSet h.fullOrder hrN h0 h0α h.index hrows hq hgen hτ (isName_check P.one_mem_P _)
    (fun K hK hk W hW hWm ↦ by
      obtain rfl : K = L := (generic_zero h0 hK).trans (generic_zero h0 hL).symm
      rw [val_check (show ∅ ∈ K from hK.one_mem)]
      exact hit W hW ((meetsRows_constTable hK.one_mem).mp hWm)) h.cond (hG.subset hpG)
  have hss := csIter_le_restrict_self S h0 hα h0α hng.1
  rw [hsq] at hss
  have hsp := hs s hng.1 (.refl hng.1) (hss.trans (lift_le hα h0α hqp))
  obtain ⟨K, hK, hsK⟩ := exists_generic M Q hng.1
  obtain ⟨htests', hnone⟩ := hbad _ hK (hK.upward hsK (hG.subset hpG) hsp)
  rw [hvσ hK] at hnone
  refine hnone ⟨B, hB, fun n hn ↦ ?_⟩
  -- The rows of the sequence belong to the generic submodel.
  have hel := elemSubmodel_generic_extension M Q h.mem h.regular hw h.power h.elem
    h.fullSet h.fullOrder hng hK hsK
  have hreg := isRegularCardinalIn_of_mem_heredCardLtIn M Q h.mem h.regular hw
    (h.elem.2.2.1 h.fullSet) hK
  obtain ⟨i, hi, hiB⟩ := hkeep K hK hsK _ (row_mem (V := (M.extend Q hK).carrier)
    (subset_genericExtension Q hK.one_mem h.mem) hreg hw hel
    ((mem_genericSubmodel_iff Q hK.one_mem).mpr ⟨_, hdN, hnd, rfl⟩) hn)
    ((meetsRows_constTable hK.one_mem).mpr ⟨ZFSet.sep_subset, fun m hm ↦ by
      obtain ⟨i, hi, hie, hiD⟩ := htests' n hn m hm
      exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, hiD⟩, hie⟩⟩)
  rw [val_check (show ∅ ∈ K from hK.one_mem)] at hiB
  obtain ⟨hi, hiD⟩ := ZFSet.mem_sep.mp hi
  exact ⟨i, hi, hiD, hiB⟩

end TopologyByExample.Forcing.ProperPreservation
