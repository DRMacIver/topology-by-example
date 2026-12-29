/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Representatives
public import TopologyByExample.Forcing.Tracked.Tasks
import TopologyByExample.Forcing.Iteration.CS.Successor
import TopologyByExample.Forcing.PartitionForcing.Slalom

/-!
# Moving decisions into a countable elementary submodel

Choose the lists of representatives in advance. In an elementary
submodel containing the choice function, each representative in the list
for a condition of the submodel belongs to the submodel. Thus the choices
are available even for basic neighbourhoods and good sets outside it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I : ZFSet.{u}}
  {D q p s b a δ ξ η α β U W x : ZFSet.{u}}

open PPointLimit

variable {N θ g : ZFSet.{u}}

/-- The submodel supplies decisions in each designated basic set, respecting
any given good set for the newly added points. -/
def CanMeet (S : PointSetting V R k I) (T : Space.{u}) (D q N U : ZFSet.{u}) : Prop :=
  ∀ s ∈ S.poset.P, s ∈ N → S.poset.Le s q → ∀ W ∈ realsIn V,
    CompactPoints.Good V R k I (Model.height V N) W →
      ∃ t ∈ S.poset.P, t ∈ N ∧ S.poset.Le t s ∧ Adds k t s W ∧
        ∃ y ∈ T.X, y ∈ N ∧ y ∈ U ∧ ZFSet.pair t y ∈ D

/-- Lists chosen simultaneously for all conditions from which the table
still reaches every level. -/
private theorem choices (S : Prepared V R k I) (hT : T.Good V) (hC : T.Close V) (hp : p ∈ T.R)
    (hJ : Joint V T R k I) (hD : IsFamily S.setting.poset T.X D) :
    ∃ g ∈ V, ZFSet.IsFunc S.setting.poset.P (ZFSet.prod (aleph1In V) (cntSubsetsIn V D)) g ∧
      ∀ s ∈ S.setting.poset.P, T.Reaches S.setting.poset p D s →
        ∃ β ∈ aleph1In V, ∃ d ∈ cntSubsetsIn V D, apply g s = ZFSet.pair β d ∧
          Lists T S.setting p s β d := by
  have hP := S.setting.poset.P_mem
  have hL := definable_le S.setting.poset
  have hX := hT.x_mem
  have hB := hT.b_mem
  have hτ := hT.tails_mem
  have hpV := trans hT.r_mem hp
  have hI := S.setting.seq_mem
  have hk := S.setting.filt_mem
  have hw := aleph1In_mem (M := V)
  have hr := realsIn_mem (V := V)
  have hd := hD.mem
  have hc := cntSubsetsIn_mem hd
  refine exists_selector_of_definable hP (prod_mem hw hc)
    (P := fun s w ↦ T.Reaches S.setting.poset p D s → ∃ β ∈ aleph1In V,
      ∃ d ∈ cntSubsetsIn V D, w = ZFSet.pair β d ∧ Lists T S.setting p s β d)
    (by
      unfold Space.Reaches Lists Space.At Witnesses Adds At In
      zfdef [S.setting.definable_inside, hL, definable_sup] <;> exact fun _ ↦ sup_mem)
    fun s hs ↦ ?_
  by_cases h : T.Reaches S.setting.poset p D s
  · obtain ⟨β, hβ, d, hd, hh⟩ := exists_lists S hT hC hp hJ hD hs h
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hβ, hd⟩, fun _ ↦ ⟨β, hβ, d, hd, rfl, hh⟩⟩
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In ZFSet.omega_zero,
    (mem_cntSubsetsIn hd).mpr ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩⟩,
    fun hh ↦ (h hh).elim⟩

/-- Choose a single submodel and the tasks for the final fusion. -/
theorem exists_tasks (S : Prepared V R k I) (hT : T.Good V) (hC : T.Close V) (hp : p ∈ T.R)
    (hJ : Joint V T R k I) (hD : IsFamily S.setting.poset T.X D)
    (hq : q ∈ S.setting.poset.P) (hl : T.Reaches S.setting.poset p D q) :
    ∃ θ N, Model V θ N ∧ q ∈ N ∧ ∅ ∈ Model.height V N ∧
      ∃ A ∈ V, A ⊆ T.B ∧ IsCountableIn V A ∧
        (∀ U ∈ A, CanMeet S.setting T D q N U) ∧
        ∀ b ∈ T.B, p ∈ b → ∃ U ∈ A, U ⊆ b := by
  obtain ⟨g, hg, hgf, hgs⟩ := choices S hT hC hp hJ hD
  have hqV := trans S.setting.poset.P_mem hq
  obtain ⟨θ, N, hm, hn⟩ :=
    PartitionForcing.exists_model (V := V) (xs := [q, g]) (by simp [hqV, hg])
  have hqN := hn q (by simp)
  have hgN := hn g (by simp)
  have h0 : ∅ ∈ Model.height V N := ZFSet.mem_inter.mpr
    ⟨elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨q, hqN⟩,
      omega_subset_aleph1In ZFSet.omega_zero⟩
  obtain ⟨A, hA, hs, hc, hhit, href⟩ := Space.task_family hT hC hp hm.height_mem
  refine ⟨θ, N, hm, hqN, h0, A, hA, hs, hc, fun U hU s hsp hsN hsq W hW hg ↦ ?_, href⟩
  obtain ⟨x, hx, hxa, hxU⟩ := hhit U hU
  have hv := elemSubmodel_apply_mem hm.mem hm.regular hm.elem.2.2 hgN hsN
    (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hsp)
  obtain ⟨β, hβ, d, hd, e, hh⟩ := hgs s hsp (hl.mono hsq)
  rw [e] at hv
  obtain ⟨hbN, hdN⟩ := hm.unpair hv
  have hb : β ∈ Model.height V N := ZFSet.mem_inter.mpr ⟨hbN, hβ⟩
  obtain ⟨ξ, hξ, hi, he⟩ := S.setting.exists_point hm.height_mem h0 hW hg
  obtain ⟨y, hy, hyU, t, ht, hts, hty, hnew⟩ :=
    hh x hx ξ hξ (hT.at_mono hb hxa) (he β hb) U (hs hU) W hW hxU hi
  obtain ⟨-, hsub, hdc⟩ := (mem_cntSubsetsIn hD.mem).mp hd
  obtain ⟨htN, hyN⟩ := hm.unpair (hm.countable_subset hdN hdc hty)
  exact ⟨t, ht, htN, hts, hnew, y, hy, hyN, hyU, hsub hty⟩

end TopologyByExample.Forcing.Tracked
