/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Table
public import TopologyByExample.Forcing.Tracked.Tasks
public import TopologyByExample.Forcing.Tracked.Reflect
public import TopologyByExample.Forcing.HitSystems.Limit
import TopologyByExample.Forcing.NoNewReals.Eval
import TopologyByExample.Forcing.NoNewReals.Successor
import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.PartitionTight.Quotient

/-!
# Preservation of closure at limits of proper iterations

Earlier generics determine sets of possible decisions. These still reach
all fibres, by quotient density. A countable part in the elementary submodel
adheres to every point of the fibre at its height. Fusion through the countable
list of basic sets at this fibre gives a countable set of witnesses at the limit.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel PPointLimit PPointLimit.Setup PartitionForcing SubOstaszewski

namespace Space

variable {M : CTM.{u}} {κ β k s q x b D θ N p : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {K : Set ZFSet.{u}} {T : Space.{u}}

private theorem stageValues_reach (hT : T.Good M.carrier) (hp : p ∈ T.R) (hkb : k ⊆ β)
    (hK : IsGeneric (P S hk) K) (hs : s ∈ (P S hβ).P) (hsK : restrict s k ∈ K)
    (hD : D ∈ M.carrier) (hl : T.Reaches (P S hβ) p D s) :
    ∀ c ∈ aleph1In M.carrier, ∃ v ∈ stageValues S hβ hk K s T.X D, T.At p c v := by
  have hsQ : s ∈ PartitionTight.quot S hβ k K := PartitionTight.mem_quot.mpr ⟨hs, hsK⟩
  intro c hc
  have hcM := trans aleph1In_mem hc
  have hpM := trans hT.r_mem hp
  have hX := hT.x_mem
  have htail := hT.tails_mem
  obtain ⟨t, ht, hts, v, hv, hcv, htv⟩ := PartitionTight.quot_dense hkb hK
    (R := fun t ↦ ∃ v ∈ T.X, T.At p c v ∧ ZFSet.pair t v ∈ D) (by unfold At; zfdef) hsQ
    fun r hr ↦ by
      obtain ⟨t, -, htr, v, hv, h⟩ := hl r hr.mem_left hr c hc
      exact ⟨t, htr, v, hv, h⟩
  exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, t, hts.mem_left, hts, htv, _,
    (mem_genericSet hK.subset).mpr (PartitionTight.mem_quot.mp ht).2, rfl⟩, hcv⟩

/-- Decisions meeting an individual basic set in the list can be obtained in
the elementary submodel. -/
private theorem exists_next (hprop : CSIterAllProper M S)
    (hT : T.Good M.carrier) (hp : p ∈ T.R) (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N) (hkb : k ⊆ β) (hkN : k ∈ N)
    (hXN : T.X ∈ N) (hBN : T.B ∈ N) (htN : T.tails ∈ N) (hpN : p ∈ N)
    (hcN : cntSubsetsIn M.carrier T.X ∈ N) (hDN : D ∈ N)
    (hK : IsGeneric (P S hk) K) (hno : NoNewReals.NoNew (P S hk))
    (hc : T.Close (M.extend _ hK).carrier) (hqK : q ∈ K)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (hsN : s ∈ N)
    (hs : s ∈ (P S hβ).P) (hsK : restrict s k ∈ K) (hl : T.Reaches (P S hβ) p D s)
    (hb : b ∈ T.B) (ha : T.At p (Model.height M.carrier N) x) (hxb : x ∈ b) :
    ∃ r ∈ N, (P S hβ).Le r s ∧ restrict r k ∈ K ∧
      ∃ v ∈ T.X, v ∈ N ∧ v ∈ b ∧ ZFSet.pair r v ∈ D := by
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
  let W := stageValues S hβ hk K s T.X D
  have hW : W ∈ E := hE.sep (hNE hXN) (.bex 1 ((PureDelta0.pair_mem 0 4 3).and
    ((PureDelta0.pair_mem 0 1 5).and (.bex 6 (pureDelta0_isRestrict 0 1 8)))))
    [(P S hβ).P, (P S hβ).le, s, D, genericSet (P S hk) K, k] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [hNE hP, hNE hL, hNE hsN, hNE hDN, hGE, hNE hkN]) fun _ _ ↦ Iff.rfl
  have hWm := stageValues_mem hK hs hT.x_mem (hm.trans hDN)
  obtain ⟨d, hd, hds, hdc, had⟩ := hc W hWm ZFSet.sep_subset p hp
    (h1.symm ▸ stageValues_reach hT hp hkb hK hs hsK (hm.trans hDN) hl)
  have hgd := ground_countable hno hK h1 hT.x_mem hd
    (fun _ hv ↦ ZFSet.sep_subset (hds hv)) hdc
  obtain ⟨v, hv, hvE, hxv⟩ := Space.reflect (W := (M.extend _ hK).carrier) hT
    (subset_genericExtension _ hK.one_mem) hE
    (hNE hXN) (hNE hBN) (hNE htN) hp (hNE hpN) (hNE hWN) (hNE hcN) hW ⟨d, hgd, hds, had⟩
    (fun _ hu huW ↦ ZFSet.mem_inter.mpr ⟨hground hu hWN huW, huW⟩) ha hb hxb
  obtain ⟨hvW, ht⟩ := ZFSet.mem_sep.mp hv
  obtain ⟨t, htE, htP, hts, htv, u, hu, rfl⟩ := hE.witness (hNE hP) (P := R v)
    ((PureDelta0.pair_mem 0 3 2).and
      ((PureDelta0.pair_mem 0 1 4).and (.bex 5 (pureDelta0_isRestrict 0 1 7))))
    [v, (P S hβ).le, s, D, genericSet (P S hk) K, k] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [hvE, hNE hL, hNE hsN, hNE hDN, hGE, hNE hkN]) (fun _ _ ↦ Iff.rfl) ht
  exact ⟨t, hground htE hP htP, hts, (mem_genericSet hK.subset).mp hu,
    v, hvW, hground hvE hXN hvW, hxv, htv⟩

/-- The limit of a proper iteration preserves closure along the fibres provided
the same is true at earlier stages and these stages add no countable sets of
ground elements. -/
theorem close_limit (hprop : CSIterAllProper M S) (hT : T.Good M.carrier)
    (hC : T.Close M.carrier) (hne : β ≠ ∅) (hlim : ∀ k ∈ β, insert k k ∈ β)
    (hno : ∀ k ∈ β, ∀ hk : k ∈ insert κ κ, NoNewReals.NoNew (P S hk))
    (ih : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K),
      T.Close (M.extend _ hK).carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (P S hβ) G) :
    T.Close (M.extend _ hG).carrier := by
  refine close_extend hT.toInternal hG (NoNewReals.aleph1_stage hprop hβ hG) ?_
  intro p hp D hD q hq hl
  have hPm := (P S hβ).P_mem
  have hDm := hD.mem
  have hX := hT.x_mem
  have hB := hT.b_mem
  have htail := hT.tails_mem
  have hpM := trans hT.r_mem hp
  have hqM := trans hPm hq
  obtain ⟨θ, N, hm, hN⟩ := PartitionForcing.exists_model (V := M.carrier) (xs := [(P S hβ).P,
    (P S hβ).le, powersetIn M.carrier (P S hβ).P, T.X, T.B, T.tails, D, p, q,
    cntSubsetsIn M.carrier T.X]) (by
      simp [hPm, hX, hB, htail, hDm, hpM, hqM, (P S hβ).le_mem, powersetIn_mem hPm,
        cntSubsetsIn_mem hX])
  have hPN := hN (P S hβ).P (by simp)
  obtain ⟨ρ, H⟩ := LabelFusion.Route.exists_route hprop hne hlim hm
    (hm.elem.2.2.1 (hN _ (by simp))) hPN (hN (P S hβ).le (by simp))
  obtain ⟨e, he, f, hf, hfe, hcl⟩ := tasks hT hC hp hm.height_mem
  have hle := definable_le (P S hβ)
  have hNm := hm.elem.1
  let J (i s : ZFSet.{u}) : Prop := (P S hβ).Le s q ∧ ∀ j ∈ i, ∀ b ∈ T.B,
    ZFSet.pair j b ∈ e → ∃ v ∈ T.X, v ∈ N ∧ v ∈ b ∧ ZFSet.pair s v ∈ D
  obtain ⟨r, hrq, hr⟩ := LabelFusion.exists_fusion H (J := J) (by unfold J; zfdef [hle])
    (fun i K hK z hzK hz s hsN _ hsK ⟨hsq, hJ⟩ ↦ by
      obtain ⟨hb, x, -, hax, hxb⟩ := hf i
      obtain ⟨t, htN, hts, htK, ht⟩ := exists_next hprop hT hp hm H.power hPN H.order (H.sub i)
        (H.info i).1 (hN _ (by simp)) (hN _ (by simp)) (hN _ (by simp)) (hN _ (by simp))
        (hN _ (by simp)) (hN _ (by simp)) hK (hno _ (H.info i).2 _)
        (ih _ (H.info i).2 _ K hK) hzK hz hsN hsq.mem_left hsK (hl.mono hsq) hb hax hxb
      refine ⟨t, htN, hts, htK, hts.trans hsq, fun j hj b hb hjb ↦ ?_⟩
      obtain ⟨j, hji, rfl⟩ := mem_zfNat_nat_iff.mp hj
      rcases (Nat.lt_succ_iff.mp hji).lt_or_eq with hlt | rfl
      · obtain ⟨v, hv, hvN, hvb, hsv⟩ := hJ _ (mem_zfNat_nat_iff.mpr ⟨j, hlt, rfl⟩) b hb hjb
        exact ⟨v, hv, hvN, hvb, hD.down hsv hts⟩
      · exact ((hfe j b).mp hjb).symm ▸ ht) hq (hN q (by simp))
    ⟨.refl hq, fun j hj ↦ (ZFSet.notMem_empty j hj).elim⟩
  have hC' := inter_mem hX hNm
  refine ⟨r, hrq, T.X ∩ N, hC', fun _ hv ↦ (ZFSet.mem_inter.mp hv).1,
    isCountableIn_of_subset hC' hNm (fun _ hv ↦ (ZFSet.mem_inter.mp hv).2) hm.elem.2.1,
    fun b hb hpb t _ htr ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl b hb hpb
  obtain ⟨u, hut, s, -, hus, -, hJ⟩ := hr (j + 1) t htr
  obtain ⟨v, hv, hvN, hvb, hsv⟩ := hJ _ (mem_zfNat_nat_iff.mpr ⟨j, by omega, rfl⟩)
    _ (hf j).1 ((hfe j _).mpr rfl)
  exact ⟨u, hut.mem_left, hut, v, ZFSet.mem_inter.mpr ⟨hv, hvN⟩, hj hvb, hD.down hsv hus⟩

end Space

end TopologyByExample.Forcing.Tracked
