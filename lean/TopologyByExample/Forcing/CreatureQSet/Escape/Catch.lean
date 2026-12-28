/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Escape.Readers
import TopologyByExample.Forcing.PartitionForcing.Different.Fusion
import TopologyByExample.Forcing.PartitionForcing.Slalom

/-!
# Fusion with an external hitting set

Work inside a second countable elementary submodel containing the
first and its hitting set. Each layer visits a table in the smaller
model and returns another tree in it. The choice of which ordinals to
take care of is made by the usual fusion in the larger model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet.Params

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit
open RowHitting PartitionTight

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {p Y N θ E H C X : ZFSet.{u}}

/-- Witnesses for a report can be taken inside the submodel. -/
theorem Reports.reflect {v i : ZFSet.{u}} (h : Reports C X p v i)
    (hm : Model V θ N) (hp : D.IsTree p) (hpN : p ∈ N) (hv : v ∈ p)
    (hCN : C ∈ N) (hXN : X ∈ N) (hX : X ⊆ ZFSet.prod C ZFSet.omega) :
    Reports (C ∩ N) X p v i := by
  obtain ⟨r, hr, hi, hs⟩ := h
  have hiN := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2
    ⟨p, hpN⟩ (ZFSet.pair_mem_prod.mp (hX hi)).2
  have hvN := hp.sub_model hm hpN hv
  have hne : ∃ x, x ∈ N := ⟨p, hpN⟩
  let R (s : ZFSet.{u}) := ZFSet.pair s i ∈ X ∧
    ∀ w ∈ p, (∀ x ∈ w, x ∈ v) ∨ (∀ x ∈ v, x ∈ w) → w ∈ s
  obtain ⟨s, hsN, h⟩ := hm.pick (sep_mem_model hm hCN (R := R) (by unfold R; bdef hne))
    ⟨r, ZFSet.mem_sep.mpr ⟨hr, hi, fun _ hw h ↦ hs (mem_subtreeAt.mpr ⟨hw, h⟩)⟩⟩
  obtain ⟨hsC, hi, hs⟩ := ZFSet.mem_sep.mp h
  exact ⟨s, ZFSet.mem_inter.mpr ⟨hsC, hsN⟩, hi,
    fun _ hw ↦ hs _ (mem_subtreeAt.mp hw).1 (mem_subtreeAt.mp hw).2⟩

/-- Use the larger model only to run the fusion. The outputs at the individual
steps and the witnesses for all hits stay in the original submodel. -/
theorem exists_hitting (hv : D.Valid V) (hMV : M ⊆ V) (hY : Y ∈ V)
    (hm : Model V θ N) (hCN : D.conds V ZFSet.omega Y ∈ N)
    (hE : E ∈ V) (hne : MeetsSet E ZFSet.omega) (hH : H ∈ V) (hpN : p ∈ N)
    (hp : D.IsCond ZFSet.omega Y p)
    (hstep : ∀ S ∈ N, D.IsCond ZFSet.omega Y S → ∀ X ∈ N,
      X ⊆ ZFSet.prod (D.conds V ZFSet.omega Y) ZFSet.omega →
      SetTable (D.poset hMV omega_mem hY) E X → ∀ n : ℕ,
      ∀ a ∈ V, a ⊆ aleph1In M → {z | z ∈ a}.Finite → ∃ k, ∀ l ≥ k, ∃ p ∈ N,
        D.Layer ZFSet.omega Y S a n l p ∧ Got (D.conds V ZFSet.omega Y) X H p) :
    ∃ q, (D.poset hMV omega_mem hY).Le q p ∧ ∀ X ∈ N,
      X ⊆ ZFSet.prod (D.conds V ZFSet.omega Y) ZFSet.omega →
      SetTable (D.poset hMV omega_mem hY) E X → ∀ r, (D.poset hMV omega_mem hY).Le r q →
        ∃ i ∈ H, ∃ b ∈ N, b ∈ D.conds V ZFSet.omega Y ∧ ZFSet.pair b i ∈ X ∧
          (D.poset hMV omega_mem hY).Compat r b := by
  let C := D.conds V ZFSet.omega Y
  let Q := D.poset hMV omega_mem hY
  let A := ZFSet.sep (fun X ↦ X ⊆ ZFSet.prod C ZFSet.omega ∧ SetTable Q E X) N
  have hC : C ∈ V := hm.trans hCN
  have hN : N ∈ V := hm.elem.1
  have hA : A ∈ V := by
    have hP := Q.P_mem
    have hle := Q.le_mem
    have hprod := prod_mem hC omega_mem
    refine sep_mem_of_definable ?_ hN
    unfold SetTable ForcingPoset.Le
    zfdef
  have h0 : ZFSet.prod C ZFSet.omega ∈ A := by
    refine ZFSet.mem_sep.mpr ⟨hm.prod_mem hCN (hm.omega_mem hpN), fun _ h ↦ h, fun r hr m h ↦ ?_⟩
    obtain ⟨i, hi, hmi⟩ := hne.2 m h
    exact ⟨i, hi, hmi, r, hr, Q.le_refl r hr, ZFSet.pair_mem_prod.mpr ⟨hr, hi⟩⟩
  have hAc := isCountableIn_of_subset hA hN ZFSet.sep_subset hm.elem.2.1
  obtain ⟨ν, hν, hf, hsurj⟩ := exists_repeating hA hAc h0
  let Γ := ZFSet.pairSep (fun X e ↦ ∃ l ∈ ZFSet.omega, ∃ s ∈ C, e = ZFSet.pair l s ∧
    s ∈ N ∧ Got C X H s) A (ZFSet.prod ZFSet.omega C)
  have hΓ : Γ ∈ V := by
    refine pairSep_mem ?_ hA (prod_mem omega_mem hC)
    have hi {X s} (hs : s ∈ C) : (∃ L ∈ ZFSet.omega, ∀ v ∈ s, dom v = L →
        ∃ i ∈ H, Reports C X s v i) ↔ Got C X H s := by
      have ht := ((mem_conds_of_valid hMV hv).mp hs).2.tree
      rw [exists_mem_omega]
      exact exists_congr fun L ↦ forall₂_congr fun v hv ↦ by
        rw [dom_eq (ht.seq hv), zfNat_injective.eq_iff]
    refine .of_iff ?_ fun X e ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
      exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ hi hs
    unfold Reports
    zfdef
    exact .subtreeAt (.var _) (.var _)
  have hget {X l s} (h : ZFSet.pair X (ZFSet.pair l s) ∈ Γ) : s ∈ N ∧ Got C X H s := by
    obtain ⟨_, _, _, _, e, _, _, _, _, e', h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
    exact h
  obtain ⟨π, hπ, h⟩ := exists_layer_fusion_param hv hMV omega_mem hY hA hΓ
  obtain ⟨θ', N', hm', hs⟩ := PartitionForcing.exists_model (V := V) (xs := [π, N]) (by
    simp only [List.mem_cons, List.not_mem_nil]
    rintro _ (rfl | rfl | h)
    exacts [hπ, hN, h.elim])
  have hNN' : N ⊆ N' := hm'.countable_subset (hs N (by simp)) hm.elem.2.1
  obtain ⟨q, hqV, hq, T, ℓ, hF⟩ := h θ' N' hm' (hs π (by simp)) ν hν p (hNN' hpN) hp (by
    intro n S _ hS hpred a haV ha haf
    have hSN : S ∈ N := hpred.elim (fun e ↦ e ▸ hpN) fun ⟨_, _, _, _, h⟩ ↦ (hget h).1
    obtain ⟨X, hnX, -⟩ := hf.2 _ (zfNat_mem_omega n)
    have hXA := (ZFSet.pair_mem_prod.mp (hf.1 hnX)).2
    obtain ⟨hXN, hX, ht⟩ := ZFSet.mem_sep.mp hXA
    obtain ⟨k, hk⟩ := hstep _ hSN hS X hXN hX ht n a (hm'.trans haV) ha haf
    refine ⟨X, hNN' hXN, hXA, hnX, k, fun l hl ↦ ?_⟩
    obtain ⟨s, hsN, hs, hg⟩ := hk l hl
    have hsC := (mem_conds_of_valid hMV hv).mpr ⟨hm.trans hsN, hs.cond⟩
    exact ⟨s, hm.trans hsN, hs, ZFSet.mem_pairSep.mpr ⟨_, hXA, _,
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega l, hsC⟩, rfl, _, zfNat_mem_omega l,
      s, hsC, rfl, hsN, hg⟩⟩)
  have hqp : q ⊆ p := hF.zero ▸ hF.sub 0
  refine ⟨q, (poset_le hMV omega_mem hY).mpr ⟨(mem_conds_of_valid hMV hv).mpr ⟨hqV, hq⟩,
    (mem_conds_of_valid hMV hv).mpr ⟨hm.trans hpN, hp⟩, hqp⟩, fun X hXN hX ht r hr ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hsurj X (ZFSet.mem_sep.mpr ⟨hXN, hX, ht⟩) 0
  obtain ⟨c, hc, hg⟩ := hF.req n
  have he := (isFunction_of_isFunc hf).2 _ _ _ hc hn
  subst c
  obtain ⟨hsN, K, hgot⟩ := hget hg
  obtain ⟨hrC, -, hrq⟩ := (poset_le hMV omega_mem hY).mp hr
  obtain ⟨hrV, hrc⟩ := (mem_conds_of_valid hMV hv).mp hrC
  obtain ⟨v, hvr, -, hvK⟩ := hrc.tree.exists_above (n := K) hrc.ne (by rw [lh_empty]; omega)
  have hrs : r ⊆ T (n+1) := fun _ h ↦ hF.sub _ (hrq h)
  have hvs := hrs hvr
  obtain ⟨i, hi, h⟩ := hgot v hvs hvK
  obtain ⟨b, hb, hbi, hb'⟩ := h.reflect hm (hF.cond _).tree hsN hvs hCN hXN hX
  obtain ⟨hbC, hbN⟩ := ZFSet.mem_inter.mp hb
  have hcone := (mem_conds_of_valid hMV hv).mpr
    ⟨subtreeAt_mem hrV (trans hrV hvr), hrc.isCond_cone hvr⟩
  exact ⟨i, hi, b, hbN, hbC, hbi, _, hcone, (poset_le hMV omega_mem hY).mpr
    ⟨hcone, hrC, subtreeAt_subset⟩, (poset_le hMV omega_mem hY).mpr
      ⟨hcone, hbC, fun _ h ↦ hb' (subtreeAt_mono hrs h)⟩⟩

end TopologyByExample.Forcing.CreatureQSet.Params
