/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.LabelFusion
public import TopologyByExample.Forcing.OstaszewskiTrees.Late
public import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
import TopologyByExample.Forcing.NoNewReals.Eval
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.NoNewReals.Successor
import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.PartitionTight.Quotient
import TopologyByExample.Forcing.PPoint.LimitMaster
import TopologyByExample.Forcing.SubOstaszewski.Preserve
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Dense systems of neighbourhoods at limits of countable support iterations

Let `T` be a dense system of neighbourhoods which is dense in the extensions at all stages before a
limit stage `β` of a proper countable support iteration. Then `T` is dense in the extension at
stage `β`.

Take a countable elementary submodel `N` of height `δ`, and a countable ordinal `β'` such that all
points from `β'` on belong to the closure of the interval from `δ` to `β'`. A labelled fusion
handles the countably many neighbourhoods of points of this interval one by one. At an earlier
stage `k` the points which can still be put into the set form an uncountable set in the extension
of `N`, which meets each of the neighbourhoods in `N` by reflection.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit PPointLimit.Setup PartitionForcing

variable {M : CTM.{u}} {κ β k s q x n T D θ N p : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {K : Set ZFSet.{u}}

/-- At an earlier stage a condition of the submodel can be extended in the submodel so that it puts
a point of a given late neighbourhood into the set. -/
private theorem exists_next (hprop : CSIterAllProper M S) (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N) (hkb : k ⊆ β) (hkN : k ∈ N) (hT : T ∈ N)
    (h : IsDenseSystemIn M.carrier T) (hD : IsTable (P S hβ) D) (hDN : D ∈ N)
    (hK : IsGeneric (P S hk) K) (hd : IsDenseIn (M.extend _ hK).carrier T) (hqK : q ∈ K)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (hsN : s ∈ N) (hs : s ∈ (P S hβ).P)
    (hsK : restrict s k ∈ K) (hl : Late (P S hβ) D s) (hx : x ∈ aleph1In M.carrier)
    (hxN : x ∉ Model.height M.carrier N) (hn : n ∈ ZFSet.omega.{u}) :
    ∃ r ∈ N, (P S hβ).Le r s ∧ restrict r k ∈ K ∧
      ∃ v ∈ aleph1In M.carrier, Nb T x n v ∧ ZFSet.pair r v ∈ D := by
  obtain ⟨hPk, hLk, hpowk⟩ := csIter_reflect_stage S hm.mem hm.regular hβ hpow hm.elem hP hL
    hk hkb hkN
  have ho : (P S hk).one ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩
  have h1 := NoNewReals.aleph1_stage hprop hk hK
  have hV := (M.extend _ hK).model
  have hsub {z : ZFSet.{u}} (hz : z ∈ M.carrier) : z ∈ (M.extend _ hK).carrier :=
    subset_genericExtension _ hK.one_mem hz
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
  -- the points which can still be put into the set
  let R (v t : ZFSet.{u}) := (P S hβ).Le t s ∧ ZFSet.pair t v ∈ D ∧
    ∃ u ∈ genericSet (P S hk) K, u = restrict t k
  let W := ZFSet.sep (fun v ↦ ∃ t ∈ (P S hβ).P, R v t) (aleph1In M.carrier)
  have hW : W ∈ E := hE.sep (hNE hWN) (.bex 1 ((PureDelta0.pair_mem 0 4 3).and
    ((PureDelta0.pair_mem 0 1 5).and (.bex 6 (pureDelta0_isRestrict 0 1 8)))))
    [(P S hβ).P, (P S hβ).le, s, D, genericSet (P S hk) K, k] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [hNE hP, hNE hL, hNE hsN, hNE hDN, hGE, hNE hkN]) fun _ _ ↦ Iff.rfl
  have hsQ : s ∈ PartitionTight.quot S hβ k K := PartitionTight.mem_quot.mpr ⟨hs, hsK⟩
  have hDm := hD.mem
  have hWu : ¬ IsCountableIn (M.extend _ hK).carrier W := by
    refine not_isCountableIn_of_unbounded (hE.trans hW) (h1.symm ▸ ZFSet.sep_subset) fun η hη ↦ ?_
    rw [h1] at hη
    have hη' := trans aleph1In_mem hη
    have hW1 := aleph1In_mem (M := M.carrier)
    obtain ⟨t, ht, hts, v, hv, hηv, htv⟩ := PartitionTight.quot_dense hkb hK
      (R := fun t ↦ ∃ v ∈ aleph1In M.carrier, η ∈ v ∧ ZFSet.pair t v ∈ D) (by zfdef) hsQ
      fun r hr ↦ by
        obtain ⟨t, -, htr, v, hv, h⟩ := hl r hr.mem_left hr η hη
        exact ⟨t, htr, v, hv, h⟩
    exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, t, hts.mem_left, hts, htv, _,
      (mem_genericSet hK.subset).mpr (PartitionTight.mem_quot.mp ht).2, rfl⟩, hηv⟩
  obtain ⟨v, hv, hvE, hxv⟩ := (h.mono (fun _ ↦ hsub) h1 hd).reflect hE (hNE hT) hW
    (h1.symm ▸ ZFSet.sep_subset) hWu (h1.symm ▸ hx) (fun hx' ↦ hxN (by
      obtain ⟨hxE, -⟩ := ZFSet.mem_inter.mp hx'
      exact ZFSet.mem_inter.mpr ⟨hground hxE hWN hx, hx⟩)) hn
  obtain ⟨hvW, ht⟩ := ZFSet.mem_sep.mp hv
  obtain ⟨t, htE, htP, hts, htv, u, hu, rfl⟩ := hE.witness (hNE hP) (P := R v)
    ((PureDelta0.pair_mem 0 3 2).and
      ((PureDelta0.pair_mem 0 1 4).and (.bex 5 (pureDelta0_isRestrict 0 1 7))))
    [v, (P S hβ).le, s, D, genericSet (P S hk) K, k] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [hvE, hNE hL, hNE hsN, hNE hDN, hGE, hNE hkN]) (fun _ _ ↦ Iff.rfl) ht
  exact ⟨t, hground htE hP htP, hts, (mem_genericSet hK.subset).mp hu, v, hvW, hxv, htv⟩

/-- **Limit stages.** A system which is dense at all stages before a limit stage of a proper
countable support iteration is dense at this stage. -/
theorem isDenseIn_limit (hprop : CSIterAllProper M S) (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T) (hne : β ≠ ∅) (hlim : ∀ k ∈ β, insert k k ∈ β)
    (ih : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K),
      IsDenseIn (M.extend _ hK).carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric (P S hβ) G) :
    IsDenseIn (M.extend _ hG).carrier T := by
  refine isDenseIn_extend hG (NoNewReals.aleph1_stage hprop hβ hG) hT fun D hD p hp hl ↦ ?_
  have hPm := (P S hβ).P_mem
  have hDm := hD.mem
  obtain ⟨θ, N, hm, hN⟩ := PartitionForcing.exists_model (V := M.carrier) (xs := [(P S hβ).P,
    (P S hβ).le, powersetIn M.carrier (P S hβ).P, T, D, p]) (by
      simp [hPm, hT, hDm, trans hPm hp, (P S hβ).le_mem, powersetIn_mem hPm])
  have hPN := hN (P S hβ).P (by simp)
  have hTN := hN T (by simp)
  obtain ⟨w, H⟩ := LabelFusion.Route.exists_route hprop hne hlim hm
    (hm.elem.2.2.1 (hN _ (by simp))) hPN (hN (P S hβ).le (by simp))
  obtain ⟨e, he, x, m, hx, hxe, β', hβ', hcl⟩ := h.exists_list hT hm.height_mem
  -- the requirements
  have hnb := definable_nb hT
  have hle := definable_le (P S hβ)
  have hpM : p ∈ M.carrier := trans hPm hp
  have hW := aleph1In_mem (M := M.carrier)
  let J (i s : ZFSet.{u}) : Prop := (P S hβ).Le s p ∧ ∀ j ∈ i, ∀ x ∈ aleph1In M.carrier,
    ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair j (ZFSet.pair x n) ∈ e →
      ∃ v ∈ aleph1In M.carrier, Nb T x n v ∧ ZFSet.pair s v ∈ D
  obtain ⟨q, hqp, hq⟩ := LabelFusion.exists_fusion H (J := J) (by unfold J; zfdef [hle, hnb])
    (fun i K hK q hqK hq s hsN hsP hsK ⟨hsp, hJ⟩ ↦ by
      obtain ⟨r, hrN, hrs, hrK, hr⟩ := exists_next hprop hm H.power hPN H.order (H.sub i)
        (H.info i).1 hTN h hD (hN D (by simp)) hK (ih _ (H.info i).2 _ K hK) hqK hq hsN hsP hsK
        (hl.mono hsp) (hx i).1 (hx i).2 (zfNat_mem_omega (m i))
      refine ⟨r, hrN, hrs, hrK, hrs.trans hsp, fun j hj y hy n hn hjy ↦ ?_⟩
      obtain ⟨j, hji, rfl⟩ := mem_zfNat_nat_iff.mp hj
      rcases (Nat.lt_succ_iff.mp hji).lt_or_eq with hlt | rfl
      · obtain ⟨v, hv, hnv, hsv⟩ := hJ _ (mem_zfNat_nat_iff.mpr ⟨j, hlt, rfl⟩) y hy n hn hjy
        exact ⟨v, hv, hnv, hD.down hsv hrs⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hxe j _).mp hjy)
        exact hr) hp (hN p (by simp))
    ⟨.refl hp, fun j hj ↦ (ZFSet.notMem_empty j hj).elim⟩
  refine ⟨q, hqp, β', hβ', fun a ha hβa n hn r hr hrq ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl a ha hβa n hn
  obtain ⟨u, hur, s, -, hus, -, hJ⟩ := hq (j + 1) r hrq
  obtain ⟨v, hv, hxv, hsv⟩ := hJ _ (mem_zfNat_nat_iff.mpr ⟨j, by omega, rfl⟩) _ (hx j).1 _
    (zfNat_mem_omega (m j)) ((hxe j _).mpr rfl)
  exact ⟨u, hur.mem_left, hur, v, hv, hj v hxv, hD.down hsv hus⟩

end TopologyByExample.Forcing.SubOstaszewski
