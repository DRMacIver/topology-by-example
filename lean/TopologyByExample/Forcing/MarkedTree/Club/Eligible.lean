/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Tables

/-!
# Reflecting the possibility of stronger table entries

A height is eligible if it can be selected while carrying a table entry,
with a further entry at an ancestor available below every compatible
condition supported below the height. Reflection at the submodel height
gives exactly this property there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club

open TransitiveModel PPointLimit PartitionTight

/-- A bounded expression of support below a height. -/
def Supported (v d : ZFSet.{u}) : Prop :=
  ∀ z ∈ v, ∃ x ∈ d, ∃ y ∈ d, z = ZFSet.pair x y

/-- Eligibility relative to a table, a tree and a fixed lower part `c`. -/
def Eligible (P D B c d : ZFSet.{u}) : Prop :=
  ∃ s ∈ P, ZFSet.pair d d ∈ s ∧ ZFSet.pair s d ∈ D ∧ (∀ z ∈ c, z ∈ s) ∧
    (∀ x ∈ d, ∀ y ∈ d, ZFSet.pair x y ∈ s → ZFSet.pair x y ∈ c) ∧
    ∀ v ∈ P, Supported v d →
      (∃ t ∈ P, (∀ z ∈ s, z ∈ t) ∧ ∀ z ∈ v, z ∈ t) →
      ∃ a ∈ d, ZFSet.pair a d ∈ B ∧ ∃ w ∈ P, Supported w d ∧
        (∀ z ∈ v, z ∈ w) ∧ ZFSet.pair w a ∈ D

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N T S P D B p c v d : ZFSet.{u}}

local notation "κ" => aleph1In V
local notation "δ" => Model.height V N

theorem supported : Supported v d ↔ v ⊆ ZFSet.prod d d :=
  ⟨fun h _ hz ↦ ZFSet.mem_prod.mpr (h _ hz), fun h _ hz ↦ ZFSet.mem_prod.mp (h hz)⟩

theorem eligible_mem (h : Model V θ N) (hκ : κ ∈ N) (hP : P ∈ N) (hD : D ∈ N)
    (hB : B ∈ N) (hc : c ∈ N) : ZFSet.sep (Eligible P D B c) κ ∈ N := by
  have hne : ∃ x, x ∈ N := ⟨_, hP⟩
  apply sep_mem_model h hκ
  unfold Eligible Supported
  bdef hne

private theorem entry (h : Model V θ N) (hκ : κ ∈ N) (hP : P ∈ N) (hD : D ∈ N)
    (hr : Reflects N δ (ancestors T δ)) (hv : v ∈ N)
    (he : ∃ w ∈ P, (∀ z ∈ v, z ∈ w) ∧ ZFSet.pair w δ ∈ D) :
    ∃ a ∈ δ, ZFSet.pair a δ ∈ tree κ T ∧ ∃ w ∈ N, w ∈ P ∧
      (∀ z ∈ v, z ∈ w) ∧ ZFSet.pair w a ∈ D := by
  have hne : ∃ x, x ∈ N := ⟨_, hP⟩
  have hf : ZFSet.sep (fun d ↦ ∃ w ∈ P, (∀ z ∈ v, z ∈ w) ∧ ZFSet.pair w d ∈ D) κ ∈ N :=
    sep_mem_model h hκ (by bdef hne)
  obtain ⟨a, ha, ha'⟩ := hr _ hf (ZFSet.mem_sep.mpr ⟨h.height_mem, he⟩)
  have hab := mem_ancestors.mp ha
  have haN := (ZFSet.mem_inter.mp hab.1).1
  have hw : ZFSet.sep (fun w ↦ (∀ z ∈ v, z ∈ w) ∧ ZFSet.pair w a ∈ D) P ∈ N :=
    sep_mem_model h hP (by bdef hne)
  obtain ⟨w, hwp, hwv, hwD⟩ := (ZFSet.mem_sep.mp ha').2
  obtain ⟨w', hw'N, hw'⟩ := h.pick hw ⟨w, ZFSet.mem_sep.mpr ⟨hwp, hwv, hwD⟩⟩
  exact ⟨a, hab.1, (mem_tree isOrdinal_aleph1In h.height_mem).mpr hab,
    w', hw'N, ZFSet.mem_sep.mp hw'⟩

theorem height_eligible (h : Model V θ N) (hκ : κ ∈ N)
    (hP : conditions V κ T S ∈ N) (hD : D ∈ N) (hr : Reflects N δ (ancestors T δ))
    (hc : ClosedDown (conditions V κ T S) D) (hp : Cond κ T S p)
    (hpδ : ZFSet.pair δ δ ∈ p) (hd : ZFSet.pair p δ ∈ D) :
    Eligible (conditions V κ T S) D (tree κ T) (part p δ) δ := by
  have hm := (mem_conditions (aleph1In_mem (M := V))).mpr hp
  refine ⟨p, hm, hpδ, hd, fun _ hz ↦ (ZFSet.mem_inter.mp hz).1,
    fun _ hx _ hy h ↦ mem_part.mpr ⟨h, hx, hy⟩, ?_⟩
  rintro v hv hvs ⟨t, ht, hpt, hvt⟩
  have hvN := (supported_iff h hκ ((mem_conditions aleph1In_mem).mp hv)).mpr
    (supported.mp hvs)
  obtain ⟨a, ha, ht, w, hwN, hw, hwv, hwD⟩ :=
    entry h hκ hP hD hr hvN ⟨t, ht, hvt, hc ht hm (fun _ hx ↦ hpt _ hx) hd⟩
  have hws := (supported_iff h hκ ((mem_conditions aleph1In_mem).mp hw)).mp hwN
  exact ⟨a, ha, ht, w, hw, supported.mpr hws, hwv, hwD⟩

end TopologyByExample.Forcing.MarkedTree.Club
