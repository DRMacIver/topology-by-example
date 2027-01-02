/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Zero
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Generic
import TopologyByExample.Forcing.Cardinals.FiniteMaps
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Lifting the initial Cohen conditions

The top condition lifts to the top of the iteration. Each other condition
is inserted as a singleton at the first coordinate. The order of these
lifts is read from the initial name for the Cohen order.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Zero

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}} {J : FSFrame M.carrier} {I d p q x y α b : ZFSet.{u}}

open Classical in
/-- Lift a Cohen condition to coordinate zero. -/
def lift (d p : ZFSet.{u}) : ZFSet.{u} :=
  if p = ∅ then ∅ else {ZFSet.pair ∅ (code d p)}

theorem lift_empty (d : ZFSet.{u}) : lift d ∅ = ∅ := by simp [lift]

theorem lift_ne (d : ZFSet.{u}) (hp : p ≠ ∅) : lift d p = {ZFSet.pair ∅ (code d p)} := by
  simp [lift, hp]

theorem lift_domain (hx : x ∈ dom (lift d p)) : x = ∅ ∧ p ≠ ∅ := by
  by_cases hp : p = ∅
  · simp [hp, lift_empty, dom_empty] at hx
  rw [lift_ne d hp] at hx
  obtain ⟨y, hy⟩ := mem_dom.1 hx
  exact ⟨(ZFSet.pair_inj.1 (ZFSet.mem_singleton.1 hy)).1, hp⟩

theorem lift_zero (d : ZFSet.{u}) (hp : p ≠ ∅) : ∅ ∈ dom (lift d p) := by
  rw [lift_ne d hp]
  exact mem_dom.2 ⟨_, ZFSet.mem_singleton.2 rfl⟩

theorem lift_apply (d p : ZFSet.{u}) : apply (lift d p) ∅ = code d p := by
  by_cases hp : p = ∅
  · rw [hp, lift_empty, code_empty, apply_eq_empty_of_notMem_dom (by simp [dom_empty])]
  rw [lift_ne d hp]
  apply apply_eq_of_mem _ (ZFSet.mem_singleton.2 rfl)
  exact ⟨fun _ h ↦ ⟨_, _, ZFSet.mem_singleton.1 h⟩, fun _ _ _ h h' ↦
    (ZFSet.pair_inj.1 ((ZFSet.mem_singleton.1 h).trans (ZFSet.mem_singleton.1 h').symm)).2⟩

/-- The first entry of a book presents the Cohen order on the given indices. -/
structure Start (J : FSFrame M.carrier) (hi : I ∈ M.carrier)
    (hb : b ∈ M.carrier) (hf : ZFSet.IsFunc J.L J.names b) (h0 : ∅ ∈ J.L) : Prop where
  /-- The carrier includes all valid tagged assignments. -/
  codes : ∀ p ∈ (poset hi).P, code (aleph1In M.carrier) p ∈ J.W
  /-- The first entry of the book is used. -/
  good : J.Good ∅ (J.le b ∅) (apply b ∅)
  /-- The first order has the fixed interpretation in every generic. -/
  eval : ∀ G, IsGeneric (J.before hb hf h0) G →
    J.eval (apply b ∅) (genericSet (J.before hb hf h0) G) = rel hi J.W

namespace Start

variable {hi : I ∈ M.carrier} {hb : b ∈ M.carrier} {hf : ZFSet.IsFunc J.L J.names b}
  {h0 : ∅ ∈ J.L} (h : Start J hi hb hf h0) {hα : α ∈ insert J.L J.L}


theorem def_lift : Definable2 M.carrier fun p z ↦ lift (aleph1In M.carrier) p = z := by
  have h₁ := empty_mem M.carrier
  have h₂ := def_code (aleph1In_mem (M := M.carrier))
  have ht : Definable2 M.carrier fun p z ↦ p = ∅ ∧ z = ∅ ∨
      p ≠ ∅ ∧ ∃ x ∈ M.carrier, code (aleph1In M.carrier) p = x ∧ z = {ZFSet.pair ∅ x} := by
    zfdef [h₂]
  refine ht.of_iff fun ρ hρ ↦ ?_
  change _ ↔ lift (aleph1In M.carrier) (ρ 0) = ρ 1
  constructor
  · rintro (⟨hp, hz⟩ | ⟨hp, _, _, he, hz⟩)
    · rw [hp, hz, lift_empty]
    rw [lift_ne _ hp, hz, he]
  intro he
  by_cases hp : ρ 0 = ∅
  · exact Or.inl ⟨hp, by rw [← he, hp, lift_empty]⟩
  have hc : code (aleph1In M.carrier) (ρ 0) ∈ M.carrier :=
    Atoms.mapset_mem (hρ 0) (Atoms.def_digit aleph1In_mem) fun _ ha ↦
      Atoms.digit_mem aleph1In_mem (trans (hρ 0) ha)
  exact Or.inr ⟨hp, _, hc, rfl, he.symm.trans (lift_ne _ hp)⟩

include h

theorem lift_mem (hα : α ∈ insert J.L J.L) (ha : ∅ ∈ α) (hp : p ∈ (poset hi).P) :
    lift (aleph1In M.carrier) p ∈ J.conds α := by
  by_cases he : p = ∅
  · rw [he, lift_empty]
    exact J.empty_mem_conds (J.stage_mem hα)
  rw [lift_ne _ he]
  refine (mem_finPartialFunsIn_iff (J.stage_mem hα) J.W_mem).2
    ⟨singleton_mem_finSubsetsIn (prod_mem (J.stage_mem hα) J.W_mem)
      (ZFSet.pair_mem_prod.2 ⟨ha, h.codes _ hp⟩), ?_⟩
  exact ⟨fun _ hz ↦ ⟨_, _, ZFSet.mem_singleton.1 hz⟩, fun _ _ _ hz hz' ↦
    (ZFSet.pair_inj.1 ((ZFSet.mem_singleton.1 hz).trans (ZFSet.mem_singleton.1 hz').symm)).2⟩

theorem first_iff (p) (hx : x ∈ J.W) (hy : y ∈ J.W) :
    FSNameMem (J.conds ∅) (J.le b ∅) (apply b ∅) (restrict p ∅) x y ↔
      decode hi y ⊆ decode hi x := by
  rw [restrict_empty_right, J.nameMem_iff_forall_generic hb hf (ZFSet.mem_insert_of_mem _ h0)
    (apply_mem_codomain hf h0) (J.empty_mem_conds (empty_mem _)) hx hy]
  constructor
  · intro H
    obtain ⟨G, hG, htop⟩ := exists_generic M _ (J.before hb hf h0).one_mem_P
    have hm := H G hG htop
    rw [h.eval G hG] at hm
    exact ((mem_rel hi).1 hm).2.2
  intro hs G hG _
  rw [h.eval G hG]
  exact (mem_rel hi).2 ⟨hx, hy, hs⟩

theorem below_lift (hle : (J.poset b hb hf α hα).Le x (lift (aleph1In M.carrier) p))
    (hp : p ∈ (poset hi).P) : p ⊆ decode hi (apply x ∅) := by
  by_cases he : p = ∅
  · rw [he]
    exact ZFSet.empty_subset _
  obtain ⟨hx, _, hd, ht⟩ := (J.mem_le_iff (J.stage_subset hα) (J.stage_mem hα)).1 hle
  have hz := lift_zero (aleph1In M.carrier) he
  have hv := ht _ hz h.good
  rw [lift_apply] at hv
  obtain ⟨_, hs, hfn, _⟩ := (J.mem_conds (J.stage_mem hα)).1 hx
  have hw := (ZFSet.pair_mem_prod.1 (hs (pair_apply_mem hfn (hd hz)))).2
  have hh := (h.first_iff x hw (h.codes _ hp)).1 hv
  rwa [decode_code hi hp] at hh

theorem lift_mono (hα : α ∈ insert J.L J.L) (ha : ∅ ∈ α)
    (hp : p ∈ (poset hi).P) (hq : q ∈ (poset hi).P) (hs : q ⊆ p) :
    (J.poset b hb hf α hα).Le (lift (aleph1In M.carrier) p) (lift (aleph1In M.carrier) q) := by
  refine (J.mem_le_iff (J.stage_subset hα) (J.stage_mem hα)).2
    ⟨h.lift_mem hα ha hp, h.lift_mem hα ha hq, ?_, ?_⟩
  · intro x hx
    obtain ⟨rfl, hn⟩ := lift_domain hx
    apply lift_zero
    intro he
    exact hn (subset_antisymm (he ▸ hs) (ZFSet.empty_subset _))
  intro x hx _
  obtain ⟨rfl, _⟩ := lift_domain hx
  rw [lift_apply, lift_apply, h.first_iff _ (h.codes _ hp) (h.codes _ hq),
    decode_code hi hp, decode_code hi hq]
  exact hs

end Start

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Zero
