/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Product
public import TopologyByExample.Forcing.Tracked.Kernel
public import TopologyByExample.Forcing.Tracked.Fibre
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Countable witnesses for simultaneous closure

Take countable parts of the two levels whose closures contain
later levels. For each pair of these two parts choose a countable
witness in the given relation, and combine the witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I δ ξ η α β U W x : ZFSet.{u}}
  {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable {p b E : ZFSet.{u}}

private theorem level_dense (S : Prepared V R k I) (hb : b ∈ aleph1In V) :
    ∃ B ∈ V, B ⊆ aleph1In V ∧ IsCountableIn V B ∧ (∀ ξ ∈ B, At I ξ b) ∧
      ∃ β ∈ aleph1In V, ∀ ξ ∈ aleph1In V, At I ξ β → Adh V R k B (In k ξ) := by
  have hI := S.setting.seq_mem
  have hbV := trans aleph1In_mem hb
  let D := ZFSet.sep (fun ξ ↦ At I ξ b) (aleph1In V)
  have hD : D ∈ V := sep_mem_of_definable (by unfold At; zfdef) aleph1In_mem
  obtain ⟨B, hB, hs, hcc, h⟩ := S.close D hD ZFSet.sep_subset fun α hα ↦ by
    obtain ⟨c, hcw, hac, hbc⟩ := exists_mem_aleph1In_above hα hb
    obtain ⟨ξ, hξ, hξc⟩ := S.setting.exists_at hcw
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, S.setting.at_anti hbc hξc⟩, S.setting.at_anti hac hξc⟩
  exact ⟨B, hB, fun _ hξ ↦ ZFSet.sep_subset (hs hξ), hcc,
    fun _ hξ ↦ (ZFSet.mem_sep.mp (hs hξ)).2, h⟩

/-- A countable subrelation already captures a high product. -/
theorem joint_countable (S : Prepared V R k I) (hT : T.Good V) (hc : T.Close V) (hp : p ∈ T.R)
    (hE : E ∈ V) (hb : b ∈ aleph1In V)
    (h : ∀ x ∈ T.X, ∀ ξ ∈ aleph1In V, T.At p b x → At I ξ b → JointAdh V T R k E x ξ) :
    ∃ d ∈ V, d ⊆ E ∧ IsCountableIn V d ∧ ∃ β ∈ aleph1In V, ∀ x ∈ T.X, ∀ ξ ∈ aleph1In V,
      T.At p β x → At I ξ β → JointAdh V T R k d x ξ := by
  obtain ⟨A, hA, hs, hAc, hAt, ha⟩ := fibre_dense hT hc hp hb
  obtain ⟨B, hB, ht, hBc, hBt, β, hβ, hβc⟩ := level_dense S hb
  have hw := aleph1In_mem (M := V)
  have hX := hT.x_mem
  have hB' := hT.b_mem
  have hr := realsIn_mem (V := V)
  have hk := S.setting.filt_mem
  have hd : Definable2 V fun z d ↦ ∀ x ∈ A, ∀ ξ ∈ B,
      z = ZFSet.pair x ξ → JointAdh V T R k d x ξ := by
    unfold JointAdh In
    zfdef [S.setting.definable_inside]
  obtain ⟨d, hd, hds, hdc, hh⟩ := Space.collect (prod_mem hA hB)
    (isCountableIn_prod hA hB hAc hBc) hE hd fun z hz ↦ by
      obtain ⟨x, hx, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨e, he, hes, hec, hea⟩ := tight_near hT S.points S.noFree
        (filterAt_mem S.points (ht hξ)) (ultra_filterAt S.points (ht hξ)) hE (hs hx)
        ((near_iff S.points).mpr (h x (hs hx) ξ (ht hξ) (hAt x hx) (hBt ξ hξ)))
      refine ⟨e, (mem_cntSubsetsIn hE).mpr ⟨he, hes, hec⟩, fun x' _ ξ' _ eq ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
      exact (near_iff S.points).mp hea
  obtain ⟨α, hα, hαc⟩ := hT.sat A hA hs hAc p hp ha
  obtain ⟨γ, hγ, hag, hbg⟩ := exists_mem_aleph1In_above hα hβ
  refine ⟨d, hd, hds, hdc, γ, hγ, fun x hx ξ hξ hxa hξa U hU hxU W hW hi ↦ ?_⟩
  obtain ⟨y, hy, hyU⟩ := hαc x hx (hT.at_mono hag hxa) U hU hxU
  have hξB := hβc ξ hξ (S.setting.at_anti hbg hξa)
  obtain ⟨O, hO, ho, hsh⟩ := shrink_inside S.setting hW hi
  obtain ⟨η, hη, hηO⟩ : ∃ η ∈ B, In k η O := by
    by_contra! hn
    obtain ⟨F, hF, hξF, hfar⟩ := ho
    exact hξB _ (co_mem hO) (fun η hη ↦
      (S.setting.ultra (ht hη) hO).resolve_left (hn η hη)) F hF hξF hfar
  obtain ⟨e, he, he'⟩ := hh _ (ZFSet.pair_mem_prod.mpr ⟨hy, hη⟩)
  obtain ⟨z, hz, ζ, hζ, hzU, hζW, hzζ⟩ := he' y hy η hη rfl U hU hyU W hW (hsh η hηO)
  exact ⟨z, hz, ζ, hζ, hzU, hζW, he hzζ⟩

end TopologyByExample.Forcing.Tracked
