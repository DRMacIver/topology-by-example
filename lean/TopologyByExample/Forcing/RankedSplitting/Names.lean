/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Forces.AtomicDefinable
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Local names for codes in a generic extension

Suppose two sequences in a generic extension take values that individually admit names
supported by a given set of conditions. Inside the extension we can choose, at each index, a
condition in the generic filter forcing those two values at that index to have such names.
Any generic containing this condition and agreeing on the given set therefore retains those
values. The sequences themselves need not have names with the same restriction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta.Ranked

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {O Q I D σ τ p q t : ZFSet.{u}}

/-- A name for a subset of `O`, using only conditions in `Q`. -/
@[expose] def LocalName (P : ForcingPoset M.carrier) (O Q σ : ZFSet.{u}) : Prop :=
  ∀ z ∈ σ, ∃ e ∈ O, ∃ p ∈ Q, ∃ c ∈ M.carrier, c = check P.one e ∧ z = ZFSet.pair c p

private theorem definable_localName (P : ForcingPoset M.carrier)
    (hO : O ∈ M.carrier) (hQ : Q ∈ M.carrier) :
    Definable1 M.carrier (LocalName P O Q) := by
  unfold LocalName
  zfdef [definable2_check P.one_mem]

theorem LocalName.isName (hσ : LocalName P O Q σ) (hQ : Q ⊆ P.P) : IsName P.P σ := by
  refine isName_iff.mpr fun z hz ↦ ?_
  obtain ⟨e, -, p, hp, _, -, rfl, rfl⟩ := hσ _ hz
  exact ⟨_, _, rfl, hQ hp, isName_check P.one_mem_P e⟩

theorem LocalName.congr (hσ : LocalName P O Q σ) (hG : P.one ∈ G) (hH : P.one ∈ H)
    (heq : ∀ p ∈ Q, p ∈ G ↔ p ∈ H) : val G σ = val H σ := by
  have hs {J K : Set ZFSet.{u}} (hj : P.one ∈ J) (hk : P.one ∈ K)
      (he : ∀ p ∈ Q, p ∈ J → p ∈ K) : val J σ ⊆ val K σ := by
    intro x hx
    obtain ⟨c, p, hp, hpJ, rfl⟩ := mem_val.mp hx
    obtain ⟨e, -, p', hp', _, -, rfl, he'⟩ := hσ _ hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact mem_val.mpr ⟨_, _, hp, he _ hp' hpJ, (val_check hk e).trans (val_check hj e).symm⟩
  ext x
  exact ⟨fun hx ↦ hs hG hH (fun p hp ↦ (heq p hp).mp) hx,
    fun hx ↦ hs hH hG (fun p hp ↦ (heq p hp).mpr) hx⟩

/-- Turn a table of pairs of values and conditions into a name. -/
theorem exists_localName (P : ForcingPoset M.carrier) (hO : O ∈ M.carrier)
    (hQ : Q ∈ M.carrier) {F : ZFSet.{u}} (hF : F ∈ M.carrier) :
    ∃ σ ∈ M.carrier, LocalName P O Q σ ∧ ∀ G : Set ZFSet.{u}, P.one ∈ G →
      ∀ e, e ∈ val G σ ↔ e ∈ O ∧ ∃ p ∈ Q, p ∈ G ∧ ZFSet.pair e p ∈ F := by
  let σ := ZFSet.pairSep (fun c p ↦ ∃ e ∈ O, c = check P.one e ∧ ZFSet.pair e p ∈ F)
    (dom (check P.one O)) Q
  refine ⟨σ, pairSep_mem (by zfdef [definable2_check P.one_mem])
    (dom_mem (check_mem P.one_mem hO)) hQ, ?_, ?_⟩
  · intro z hz
    obtain ⟨c, hc, p, hp, rfl, e, he, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨_, he, _, hp, _, check_mem P.one_mem (trans hO he), rfl, rfl⟩
  intro G hG e
  constructor
  · intro he
    obtain ⟨c, p, hp, hpG, rfl⟩ := mem_val.mp he
    obtain ⟨c', -, p', hp', heq, e, heO, rfl, hF'⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    rw [val_check hG]
    exact ⟨heO, _, hp', hpG, hF'⟩
  · rintro ⟨he, p, hp, hpG, hF'⟩
    have hc : check P.one e ∈ dom (check P.one O) :=
      mem_dom.mpr ⟨_, mem_check.mpr ⟨e, he, rfl⟩⟩
    exact mem_val.mpr ⟨_, _, ZFSet.mem_pairSep.mpr ⟨_, hc, _, hp, rfl, _, he, rfl, hF'⟩,
      hpG, val_check hG e⟩

private def Decides (P : ForcingPoset M.carrier) (O Q τ t p : ZFSet.{u}) : Prop :=
  ∃ σ ∈ M.carrier, LocalName P O Q σ ∧ ∃ c ∈ M.carrier, c = check P.one t ∧
    ∃ d ∈ M.carrier, d = opairName P.one c σ ∧ ForcesMem P p d τ

private theorem definable_decides (P : ForcingPoset M.carrier)
    (hO : O ∈ M.carrier) (hQ : Q ∈ M.carrier) (hτ : τ ∈ M.carrier) :
    Definable2 M.carrier (Decides P O Q τ) := by
  unfold Decides
  zfdef [definable_localName P hO hQ, definable2_check P.one_mem,
    definable3_opairName P.one_mem, definable3_forcesMem P]

private theorem Decides.mono (hp : Decides P O Q τ t p) (hle : P.Le q p) :
    Decides P O Q τ t q := by
  obtain ⟨σ, hσ, hl, c, hc, hco, d, hd, hdo, hf⟩ := hp
  exact ⟨σ, hσ, hl, c, hc, hco, d, hd, hdo, hf.mono hle⟩

private theorem Decides.holds (hp : Decides P O Q τ t p) (hQ : Q ⊆ P.P)
    (hτ : τ ∈ M.carrier) (hn : IsName P.P τ) (hG : IsGeneric P G) (hpg : p ∈ G) :
    ∃ x, ZFSet.pair t x ∈ val G τ ∧ ∀ H, IsGeneric P H → p ∈ H →
      (∀ q ∈ Q, q ∈ G ↔ q ∈ H) → ZFSet.pair t x ∈ val H τ := by
  obtain ⟨σ, -, hl, _, -, rfl, _, hd, rfl, hf⟩ := hp
  have hd' := isName_opairName P.one_mem_P (isName_check P.one_mem_P t) (hl.isName hQ)
  have hs {J} (hj : IsGeneric P J) (hpj : p ∈ J) : ZFSet.pair t (val J σ) ∈ val J τ := by
    have h := (truth_mem hj hd hτ hd' hn).mpr ⟨_, hpj, hf⟩
    rwa [val_opairName hj.one_mem, val_check hj.one_mem] at h
  refine ⟨_, hs hG hpg, fun H hH hph heq ↦ ?_⟩
  rw [hl.congr hG.one_mem hH.one_mem heq]
  exact hs hH hph

private theorem exists_decides (hG : IsGeneric P G) (ht : t ∈ M.carrier) (hQ : Q ⊆ P.P)
    (hτ : τ ∈ M.carrier) (hn : IsName P.P τ)
    (hv : ∃ x, ZFSet.pair t x ∈ val G τ ∧
      ∃ σ ∈ M.carrier, LocalName P O Q σ ∧ val G σ = x) :
    ∃ p ∈ G, Decides P O Q τ t p := by
  obtain ⟨x, hx, σ, hσ, hl, rfl⟩ := hv
  have hc := check_mem P.one_mem ht
  have hd := opairName_mem P.one_mem hc hσ
  have hd' := isName_opairName P.one_mem_P (isName_check P.one_mem_P t) (hl.isName hQ)
  obtain ⟨p, hp, hf⟩ := (truth_mem hG hd hτ hd' hn).mp (by
    rwa [val_opairName hG.one_mem, val_check hG.one_mem])
  exact ⟨_, hp, _, hσ, hl, _, hc, rfl, _, hd, rfl, hf⟩

/-- Choose a condition for each index preserving the values of both sequences there under
changes of the generic filter which do not affect the conditions in `Q`. -/
theorem exists_addresses (hG : IsGeneric P G)
    (hI : I ∈ M.carrier) (hO : O ∈ M.carrier) (hQ : Q ∈ M.carrier) (hs : Q ⊆ P.P)
    {A B : ZFSet.{u}} (ha : A ∈ M.carrier) (hb : B ∈ M.carrier)
    (han : IsName P.P A) (hbn : IsName P.P B)
    (haf : ZFSet.IsFunc I D (val G A)) (hbf : ZFSet.IsFunc I D (val G B))
    (hAll : ∀ t ∈ I, ∃ σ ∈ M.carrier, LocalName P O Q σ ∧ val G σ = apply (val G A) t)
    (hBll : ∀ t ∈ I, ∃ σ ∈ M.carrier, LocalName P O Q σ ∧ val G σ = apply (val G B) t)
    (hp : p ∈ G) :
    ∃ f ∈ (M.extend P hG).carrier, ZFSet.IsFunc I P.P f ∧
      ∀ t ∈ I, apply f t ∈ G ∧ P.Le (apply f t) p ∧
      ∀ H, IsGeneric P H → apply f t ∈ H → (∀ q ∈ Q, q ∈ G ↔ q ∈ H) →
        ZFSet.pair t (apply (val G A) t) ∈ val H A ∧
        ZFSet.pair t (apply (val G B) t) ∈ val H B := by
  let W := ZFSet.pairSep (fun t q ↦ Decides P O Q A t q ∧ Decides P O Q B t q) I P.P
  have hW : W ∈ M.carrier := pairSep_mem
    (P := fun t q ↦ Decides P O Q A t q ∧ Decides P O Q B t q)
    ((definable_decides P hO hQ ha).and (definable_decides P hO hQ hb)) hI P.P_mem
  let V := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have hG' : genericSet P G ∈ V := genericSet_mem_genericExtension P hG.toIsFilter
  have hpV := hsub (trans P.P_mem (hG.subset hp))
  have hW' := hsub hW
  have hl := hsub P.le_mem
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (hsub hI) (hsub P.P_mem)
    (P := fun t q ↦ q ∈ genericSet P G ∧ ZFSet.pair q p ∈ P.le ∧ ZFSet.pair t q ∈ W)
    (by zfdef) fun t ht ↦ by
      have htM := trans hI ht
      obtain ⟨x, hx, hdx⟩ := exists_decides hG htM hs ha han
        ⟨_, pair_apply_mem_of_isFunc haf ht, hAll _ ht⟩
      obtain ⟨y, hy, hdy⟩ := exists_decides hG htM hs hb hbn
        ⟨_, pair_apply_mem_of_isFunc hbf ht, hBll _ ht⟩
      obtain ⟨r, hr, hrx, hry⟩ := hG.directed hx hy
      obtain ⟨q, hq, hqr, hqp⟩ := hG.directed hr hp
      exact ⟨_, hG.subset hq, (mem_genericSet hG.subset).mpr hq, hqp, pair_mem_pairSep.mpr
        ⟨ht, hG.subset hq, hdx.mono (hqr.trans hrx), hdy.mono (hqr.trans hry)⟩⟩
  refine ⟨_, hf, hff, fun t ht ↦ ?_⟩
  obtain ⟨hq, hqp, hqt⟩ := hfs _ ht
  have hqg := (mem_genericSet hG.subset).mp hq
  obtain ⟨-, -, hda, hdb⟩ := pair_mem_pairSep.mp hqt
  obtain ⟨x, hx, hx'⟩ := hda.holds hs ha han hG hqg
  obtain ⟨y, hy, hy'⟩ := hdb.holds hs hb hbn hG hqg
  refine ⟨hqg, hqp, fun H hH hqh heq ↦ ?_⟩
  rw [(pair_mem_iff_apply_eq haf ht).mp hx, (pair_mem_iff_apply_eq hbf ht).mp hy]
  exact ⟨hx' _ hH hqh heq, hy' _ hH hqh heq⟩

end TopologyByExample.Forcing.SplittingCompacta.Ranked
