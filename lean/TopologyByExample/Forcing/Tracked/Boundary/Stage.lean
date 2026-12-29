/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boundary.Tests
public import TopologyByExample.Forcing.Tracked.Boundary.Quotient
import TopologyByExample.Forcing.NoNewReals.Eval
import TopologyByExample.Forcing.NoNewReals.Successor
import TopologyByExample.Forcing.PartitionForcing.Slalom

/-!
# Reflected decisions in the quotient

Reflect a test which can still be put in the hit code into the generic
extension of the elementary submodel. Reflecting a condition deciding
this test then gives a suitable condition in the original submodel.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel PPointLimit PPointLimit.Setup PartitionForcing SubOstaszewski

variable {M : CTM.{u}} {κ β k s q x b D θ N p : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {K : Set ZFSet.{u}} {A : Boundary.{u}}

/-- A task on a possible value of a table can be met in a ground submodel
whenever it has a witness in the extension of the submodel. -/
theorem exists_stage_value {B : ZFSet.{u}} {Task : ZFSet.{u} → Prop}
    (hprop : CSIterAllProper M S) (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N) (hkb : k ⊆ β) (hkN : k ∈ N)
    (hBN : B ∈ N) (hDN : D ∈ N) (hK : IsGeneric (P S hk) K) (hqK : q ∈ K)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (hsN : s ∈ N)
    (h : ∀ E, Model (M.extend _ hK).carrier θ E → N ⊆ E →
      (∀ u ∈ E, u ∈ aleph1In M.carrier → u ∈ Model.height M.carrier N) →
      stageValues S hβ hk K s B D ∈ E → ∃ v ∈ stageValues S hβ hk K s B D, v ∈ E ∧ Task v) :
    ∃ r ∈ N, (P S hβ).Le r s ∧ restrict r k ∈ K ∧
      ∃ v ∈ B, v ∈ N ∧ Task v ∧ ZFSet.pair r v ∈ D := by
  obtain ⟨hPk, hLk, hpowk⟩ := csIter_reflect_stage S hm.mem hm.regular hβ hpow hm.elem hP hL
    hk hkb hkN
  have ho : (P S hk).one ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩
  have h1 := NoNewReals.aleph1_stage hprop hk hK
  have hV := (M.extend _ hK).model
  have hE := NoNewReals.model_extend hK h1 hm hPk hLk hpowk hq hqK
  let E := genericSubmodel (P S hk) N K
  have hNE {z : ZFSet.{u}} (hz : z ∈ N) : z ∈ E :=
    (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨_, hm.check_mem ho hz,
      isName_check (P S hk).one_mem_P z, val_check hK.one_mem z⟩
  have hground {z A : ZFSet.{u}} (hz : z ∈ E) (hA : A ∈ N) (hzA : z ∈ A) : z ∈ N := by
    obtain ⟨τ, hτ, hτn, rfl⟩ := (mem_genericSubmodel_iff _ hK.one_mem).mp hz
    exact genericSubmodel_val_mem_ground M _ hm.mem hm.regular hm.omega hpowk hm.elem hPk hLk ho hA
      hτ hτn hq hK hqK hzA
  have hGE : genericSet (P S hk) K ∈ E := (mem_genericSubmodel_iff _ hK.one_mem).mpr
    ⟨_, NoNewReals.gDot_mem_model hm ho hPk, isName_gDot (P S hk).one_mem_P,
      val_gDot hK.toIsFilter⟩
  have hWN := hm.aleph1 hP
  -- the members which can still be put into the family
  let R (v t : ZFSet.{u}) := (P S hβ).Le t s ∧ ZFSet.pair t v ∈ D ∧
    ∃ u ∈ genericSet (P S hk) K, u = restrict t k
  let W := stageValues S hβ hk K s B D
  have hW : W ∈ E := hE.sep (hNE hBN) (.bex 1 ((PureDelta0.pair_mem 0 4 3).and
    ((PureDelta0.pair_mem 0 1 5).and (.bex 6 (pureDelta0_isRestrict 0 1 8)))))
    [(P S hβ).P, (P S hβ).le, s, D, genericSet (P S hk) K, k] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [hNE hP, hNE hL, hNE hsN, hNE hDN, hGE, hNE hkN]) fun _ _ ↦ Iff.rfl
  obtain ⟨v, hv, hvE, hxv⟩ := h E hE (fun _ hz ↦ hNE hz)
    (fun _ hu huW ↦ ZFSet.mem_inter.mpr ⟨hground hu hWN huW, huW⟩) hW
  obtain ⟨hvW, ht⟩ := ZFSet.mem_sep.mp hv
  obtain ⟨t, htE, htP, hts, htv, u, hu, rfl⟩ := hE.witness (hNE hP) (P := R v)
    ((PureDelta0.pair_mem 0 3 2).and
      ((PureDelta0.pair_mem 0 1 4).and (.bex 5 (pureDelta0_isRestrict 0 1 7))))
    [v, (P S hβ).le, s, D, genericSet (P S hk) K, k] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [hvE, hNE hL, hNE hsN, hNE hDN, hGE, hNE hkN]) (fun _ _ ↦ Iff.rfl) ht
  exact ⟨t, hground htE hP htP, hts, (mem_genericSet hK.subset).mp hu,
    v, hvW, hground hvE hBN hvW, hxv, htv⟩

namespace Boundary

/-- Every basic clopen meeting the fibre at the height of the model admits a
positive decision inside it from the model. -/
theorem exists_next (hprop : CSIterAllProper M S)
    (hT : A.T.Good M.carrier) (hc : A.T.Close M.carrier) (hJ : A.J ∈ M.carrier)
    (hp : p ∈ A.T.R) (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N) (hkb : k ⊆ β) (hkN : k ∈ N)
    (hXN : A.T.X ∈ N) (hBN : A.T.B ∈ N) (htN : A.T.tails ∈ N) (hpN : p ∈ N)
    (hcN : cntSubsetsIn M.carrier A.T.B ∈ N) (hDN : D ∈ N)
    (hK : IsGeneric (P S hk) K) (h : A.Holds (M.extend _ hK).carrier) (hqK : q ∈ K)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (hsN : s ∈ N)
    (hs : s ∈ (P S hβ).P) (hsK : restrict s k ∈ K) (hD : IsFamily (P S hβ) A.T.B D)
    (ho : A.Offers (P S hβ) p D s) (hb : b ∈ A.T.B)
    (ha : A.T.At p (Model.height M.carrier N) x) (hxb : x ∈ b) :
    ∃ r ∈ N, (P S hβ).Le r s ∧ restrict r k ∈ K ∧
      ∃ c ∈ A.T.B, c ∈ N ∧ c ⊆ b ∧ ZFSet.pair r c ∈ D := by
  obtain ⟨a, hav, hs'⟩ := h _ (stageValues_mem hK hs hT.b_mem hD.mem)
    (hit_stageValues hT.b_mem hkb hK hD ho) p hp
    (reaches_stageValues hT.b_mem hJ hkb hK hs hsK hD.mem ho)
  rw [NoNewReals.aleph1_stage hprop hk hK] at hav
  refine exists_stage_value (Task := fun c ↦ c ⊆ b) hprop hm hpow hP hL hkb hkN
    hBN hDN hK hqK hq hsN fun _ hE hNE hheight hW ↦ ?_
  exact reflect (W := (M.extend _ hK).carrier) hT hc (subset_genericExtension _ hK.one_mem) hE
    (hNE hXN) (hNE hBN) (hNE htN) hp (hNE hpN) (hNE (hm.aleph1 hP))
    (hNE hcN) hW ⟨a, hav, hs'⟩ hheight ha hb hxb

end Boundary

end TopologyByExample.Forcing.Tracked
