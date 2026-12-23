/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.LabelFusion
public import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
public import TopologyByExample.Forcing.OstaszewskiFull.Late
public import TopologyByExample.Forcing.CompactLSpaces.Approximation
import TopologyByExample.Forcing.NoNewReals.Eval
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.NoNewReals.Successor
import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.PartitionTight.Quotient
import TopologyByExample.Forcing.PPoint.LimitMaster
import TopologyByExample.Forcing.SubOstaszewski.Preserve
import TopologyByExample.Forcing.TreePoset.Promise
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Limits of iterations which keep approximation systems tight

An approximation system which is tight at all stages before a limit stage of a proper countable
support iteration is tight at this stage. The proof is a fusion. At an earlier stage `k` let `W` be
the set of the objects which conditions with restriction in the generic filter can put into the
named set. A good ordinal for `W` in the submodel gives the next condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Approximation

open TransitiveModel PPointLimit PPointLimit.Setup PartitionForcing Runs SubOstaszewski

variable {M : CTM.{u}} {κ β k s q t J O C L R D θ N : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {K : Set ZFSet.{u}}

/-- At an earlier stage a condition of the submodel of height `δ` can be extended in the submodel so
that it decides `(δ, t)`. -/
private theorem exists_next (hprop : CSIterAllProper M S) (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hP : (P S hβ).P ∈ N) (hLe : (P S hβ).le ∈ N) (hkb : k ⊆ β) (hkN : k ∈ N)
    (h : IsApprox M.carrier J O C L R) (hJN : J ∈ N) (hON : O ∈ N) (hCN : C ∈ N) (hLN : L ∈ N)
    (hRN : R ∈ N) (hDN : D ∈ N)
    (hK : IsGeneric (P S hk) K) (hf : IsTight (M.extend _ hK).carrier J O L R) (hqK : q ∈ K)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (hsN : s ∈ N) (hs : s ∈ (P S hβ).P)
    (hsK : restrict s k ∈ K) (ht : t ∈ J) :
    ∃ r ∈ N, (P S hβ).Le r s ∧ restrict r k ∈ K ∧
      Decides (P S hβ) O L R D (Model.height M.carrier N) t r := by
  obtain ⟨hPk, hLk, hpowk⟩ := csIter_reflect_stage S hm.mem hm.regular hβ hpow hm.elem hP hLe
    hk hkb hkN
  have ho : (P S hk).one ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩
  have h1 := NoNewReals.aleph1_stage hprop hk hK
  have hsub {z : ZFSet.{u}} (hz : z ∈ M.carrier) : z ∈ (M.extend _ hK).carrier :=
    subset_genericExtension _ hK.one_mem hz
  have h' := h.mono (fun _ ↦ hsub) h1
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
  -- the objects which can still be put into the set
  let F (v r : ZFSet.{u}) := (P S hβ).Le r s ∧ ZFSet.pair r v ∈ D ∧
    ∃ u ∈ genericSet (P S hk) K, u = restrict r k
  let W := ZFSet.sep (fun v ↦ ∃ r ∈ (P S hβ).P, F v r) O
  have hW : W ∈ E := hE.sep (hNE hON) (.bex 1 ((PureDelta0.pair_mem 0 4 3).and
    ((PureDelta0.pair_mem 0 1 5).and (.bex 6 (pureDelta0_isRestrict 0 1 8)))))
    [(P S hβ).P, (P S hβ).le, s, D, genericSet (P S hk) K, k] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [hNE hP, hNE hLe, hNE hsN, hNE hDN, hGE, hNE hkN]) fun _ _ ↦ Iff.rfl
  have hWO : W ⊆ O := ZFSet.sep_subset
  obtain ⟨γ, hγE, hγ⟩ := exists_good_mem hE (hNE hJN) (hNE hLN) (hNE hRN) hW
    (hf W (hE.trans hW) hWO)
  obtain ⟨hγE, hγ1⟩ := ZFSet.mem_inter.mp hγE
  rw [h1] at hγ1
  have hγN : γ ∈ N := hground hγE hWN hγ1
  have hδ := hm.height_mem
  obtain ⟨t', ht', hR', hL'⟩ := h.restrict _ hδ γ (ZFSet.mem_inter.mpr ⟨hγN, hγ1⟩) t ht
  have htN : t' ∈ N := hm.countable_subset hJN h.label_countable ht'
  have hDm := hm.trans hDN
  have hPM := (P S hβ).P_mem
  have hγM := hm.trans hγN
  have htM := hm.trans htN
  have hOM := h.obj_mem
  by_cases hW' : ∃ o ∈ W, Tr R o γ t'
  · obtain ⟨o, hoW, hoL⟩ := hγ t' ht' hW'
    obtain ⟨hoO, hr⟩ := ZFSet.mem_sep.mp hoW
    have hoN : o ∈ N := h.mem_model hm hON hCN hoO hγ1
      (fun x hx ↦ (hδ |> (isOrdinal_aleph1In.mem ·)).isTransitive.mem_trans hx
        (ZFSet.mem_inter.mpr ⟨hγN, hγ1⟩)) ht' hoL
    obtain ⟨r, hrE, hrP, hrs, hro, u, hu, rfl⟩ := hE.witness (hNE hP) (P := F o)
      ((PureDelta0.pair_mem 0 3 2).and
        ((PureDelta0.pair_mem 0 1 4).and (.bex 5 (pureDelta0_isRestrict 0 1 7))))
      [o, (P S hβ).le, s, D, genericSet (P S hk) K, k] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false]
        rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
        exacts [hNE hoN, hNE hLe, hNE hsN, hNE hDN, hGE, hNE hkN]) (fun _ _ ↦ Iff.rfl) hr
    exact ⟨r, hground hrE hP hrP, hrs, (mem_genericSet hK.subset).mp hu,
      .inl ⟨o, hoO, hL' o hoO hoL, hro⟩⟩
  · have hle := definable_le (P S hβ)
    have hR := definable_tr h.right_mem
    let B (r : ZFSet.{u}) := ∀ r' ∈ (P S hβ).P, (P S hβ).Le r' r → ∀ o ∈ O, Tr R o γ t' →
      ZFSet.pair r' o ∉ D
    have hBd : Definable1 M.carrier fun r ↦
        (∃ o ∈ O, Tr R o γ t' ∧ ZFSet.pair r o ∈ D) ∨ B r := by zfdef [hle, hR]
    obtain ⟨r, hr, hrs, hr'⟩ := PartitionTight.quot_dense hkb hK hBd
      (PartitionTight.mem_quot.mpr ⟨hs, hsK⟩) fun r hr ↦ by
        by_cases hb : ∃ r' ∈ (P S hβ).P, (P S hβ).Le r' r ∧ ∃ o ∈ O, Tr R o γ t' ∧
            ZFSet.pair r' o ∈ D
        · obtain ⟨r', -, hr', hb⟩ := hb
          exact ⟨r', hr', .inl hb⟩
        · exact ⟨r, .refl hr.mem_left, .inr fun r' hr'P hr' o ho hoR hro ↦
            hb ⟨r', hr'P, hr', o, ho, hoR, hro⟩⟩
    have hgen {r : ZFSet.{u}} (hr : r ∈ PartitionTight.quot S hβ k K) :
        ∃ u ∈ genericSet (P S hk) K, u = restrict r k :=
      ⟨_, (mem_genericSet hK.subset).mpr (PartitionTight.mem_quot.mp hr).2, rfl⟩
    have hrB : B r := hr'.resolve_left fun ⟨o, ho, hoR, hro⟩ ↦ hW' ⟨o,
      ZFSet.mem_sep.mpr ⟨ho, r, hrs.mem_left, hrs, hro, hgen hr⟩, hoR⟩
    obtain ⟨r, hrE, hrP, hrs, ⟨u, hu, rfl⟩, hrB⟩ := hE.witness (hNE hP)
      (P := fun r ↦ (P S hβ).Le r s ∧ (∃ u ∈ genericSet (P S hk) K, u = restrict r k) ∧ B r)
      ((PureDelta0.pair_mem 0 2 1).and ((PureDelta0.bex 3 (pureDelta0_isRestrict 0 1 5)).and
        (.ball 5 ((PureDelta0.pair_mem 0 1 2).imp (.ball 7 ((delta0_tr 9 0 10 11).imp
          (PureDelta0.pair_mem 1 0 12).not))))))
      [(P S hβ).le, s, genericSet (P S hk) K, k, (P S hβ).P, O, R, γ, t', D] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false]
        rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
        exacts [hNE hLe, hNE hsN, hGE, hNE hkN, hNE hP, hNE hON, hNE hRN, hγE, hNE htN, hNE hDN])
      (fun _ _ ↦ Iff.rfl) ⟨r, hrs.mem_left, hrs, hgen hr, hrB⟩
    exact ⟨r, hground hrE hP hrP, hrs, (mem_genericSet hK.subset).mp hu,
      .inr fun r' hr' o ho hoR ↦ hrB r' hr'.mem_left hr' o ho (hR' o ho hoR)⟩

/-- **Limit stages.** A system which is tight at all stages before a limit stage of a proper
countable support iteration is tight at this stage. -/
theorem isTight_limit (hprop : CSIterAllProper M S) (h : IsApprox M.carrier J O C L R)
    (hne : β ≠ ∅) (hlim : ∀ k ∈ β, insert k k ∈ β)
    (ih : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K),
      IsTight (M.extend _ hK).carrier J O L R) {G : Set ZFSet.{u}} (hG : IsGeneric (P S hβ) G) :
    IsTight (M.extend _ hG).carrier J O L R := by
  refine isTight_extend h hG (NoNewReals.aleph1_stage hprop hβ hG) fun D hD p hp ↦ ?_
  have hPm := (P S hβ).P_mem
  have hDm := hD.mem
  have hJ := h.label_mem
  have hO := h.obj_mem
  obtain ⟨θ, N, hm, hN⟩ := PartitionForcing.exists_model (V := M.carrier) (xs := [(P S hβ).P,
    (P S hβ).le, powersetIn M.carrier (P S hβ).P, J, O, C, L, R, D, p]) (by
      simp [hPm, hJ, hO, h.list_mem, h.left_mem, h.right_mem, hDm, trans hPm hp, (P S hβ).le_mem,
        powersetIn_mem hPm])
  have hPN := hN (P S hβ).P (by simp)
  obtain ⟨w, H⟩ := LabelFusion.Route.exists_route hprop hne hlim hm
    (hm.elem.2.2.1 (hN _ (by simp))) hPN (hN (P S hβ).le (by simp))
  obtain ⟨i, hi, hin⟩ := h.label_countable
  have hδ := hm.height_mem
  set δ := Model.height M.carrier N with hδdef
  have hδM := trans aleph1In_mem hδ
  -- the requirements
  have hle := definable_le (P S hβ)
  have hL := definable_tr h.left_mem
  have hR := definable_tr h.right_mem
  have hpM : p ∈ M.carrier := trans hPm hp
  let Q (n s : ZFSet.{u}) : Prop := (P S hβ).Le s p ∧ ∀ m ∈ n, ∀ t ∈ J, ZFSet.pair t m ∈ i →
    ((∃ o ∈ O, Tr L o δ t ∧ ZFSet.pair s o ∈ D) ∨
      ∀ r ∈ (P S hβ).P, (P S hβ).Le r s → ∀ o ∈ O, Tr R o δ t → ZFSet.pair r o ∉ D)
  have hd {t s} : Decides (P S hβ) O L R D δ t s ↔ ((∃ o ∈ O, Tr L o δ t ∧ ZFSet.pair s o ∈ D) ∨
      ∀ r ∈ (P S hβ).P, (P S hβ).Le r s → ∀ o ∈ O, Tr R o δ t → ZFSet.pair r o ∉ D) :=
    or_congr_right ⟨fun h r _ ↦ h r, fun h r hr ↦ h r hr.mem_left hr⟩
  obtain ⟨q, hqp, hq⟩ := LabelFusion.exists_fusion H (J := Q) (by unfold Q; zfdef [hle, hL, hR])
    (fun n K hK q hqK hq s hsN hsP hsK ⟨hsp, hQ⟩ ↦ by
      have key : ∃ r ∈ N, (P S hβ).Le r s ∧ restrict r (stage w n) ∈ K ∧ ∀ t ∈ J,
          ZFSet.pair t (zfNat n) ∈ i → Decides (P S hβ) O L R D δ t r := by
        by_cases ht : ∃ t ∈ J, ZFSet.pair t (zfNat n) ∈ i
        · obtain ⟨t, ht, htn⟩ := ht
          obtain ⟨r, hrN, hrs, hrK, hr⟩ := exists_next (D := D) hprop hm H.power hPN H.order
            (H.sub n) (H.info n).1 h (hN J (by simp)) (hN O (by simp)) (hN C (by simp))
            (hN L (by simp)) (hN R (by simp)) (hN D (by simp)) hK
            (ih _ (H.info n).2 _ K hK) hqK hq hsN hsP hsK ht
          exact ⟨r, hrN, hrs, hrK, fun t' ht' htn' ↦
            hin.2 t ht t' ht' _ (zfNat_mem_omega n) htn htn' ▸ hr⟩
        · exact ⟨s, hsN, .refl hsP, hsK, fun t ht' htn ↦ (ht ⟨t, ht', htn⟩).elim⟩
      obtain ⟨r, hrN, hrs, hrK, hr⟩ := key
      refine ⟨r, hrN, hrs, hrK, hrs.trans hsp, fun m hm t ht htm ↦ hd.mp ?_⟩
      obtain ⟨m, hmn, rfl⟩ := mem_zfNat_nat_iff.mp hm
      rcases (Nat.lt_succ_iff.mp hmn).lt_or_eq with hlt | rfl
      · exact (hd.mpr (hQ _ (mem_zfNat_nat_iff.mpr ⟨m, hlt, rfl⟩) t ht htm)).mono hD hrs
      · exact hr t ht htm) hp (hN p (by simp))
    ⟨.refl hp, fun j hj ↦ (ZFSet.notMem_empty j hj).elim⟩
  refine ⟨q, hqp, δ, hδ, fun t ht r hrq ↦ ?_⟩
  obtain ⟨n, hn, -⟩ := hin.1.2 t ht
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hin.1.1 hn)).2
  obtain ⟨u, hur, s, -, hus, -, hQ⟩ := hq (n + 1) r hrq
  exact ⟨u, hur, (hd.mpr (hQ _ (mem_zfNat_nat_iff.mpr ⟨n, by omega, rfl⟩) t ht hn)).mono hD hus⟩

end TopologyByExample.Forcing.Approximation
