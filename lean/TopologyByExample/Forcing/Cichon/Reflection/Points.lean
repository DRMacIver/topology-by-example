/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Generics
public import TopologyByExample.Forcing.Cichon.Preparation.Weighted

/-!
# Reading joins at a generic point

The collapse sends a visible dense set to a dense set. Apply this to the
set deciding whether a given join is true. In a ccc algebra countably many
terms of the join suffice, so one can keep the corresponding indices in
the elementary hull and read an existential quantifier there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u v w

open Filter hiding map_inf map_bot map_top
open BooleanForcing

variable {B : Type u} [CompleteBooleanAlgebra B]

private def deciding (U : Set B) : ZFSet.{u} :=
  codeSet {p : (Positive B)ᵒᵈ | Disjoint (BooleanForcing.val (OrderDual.ofDual p)) (sSup U) ∨
    ∃ b ∈ U, BooleanForcing.val (OrderDual.ofDual p) ≤ b}

private theorem mem_deciding {U : Set B} {q : Positive B} :
    code q ∈ deciding U ↔ Disjoint (BooleanForcing.val q) (sSup U) ∨
      ∃ b ∈ U, BooleanForcing.val q ≤ b :=
  preorderCode_mem_codeSet_iff

variable [Nontrivial B]

private theorem dense_deciding (U : Set B) : (poset B).IsDense (deciding U) := by
  intro p hp
  obtain ⟨p, rfl⟩ := (mem_preorderConditions (P := (Positive B)ᵒᵈ)).mp hp
  let q := OrderDual.ofDual p
  let a := BooleanForcing.val q
  by_cases h : Disjoint a (sSup U)
  · exact ⟨code q, mem_deciding.mpr (Or.inl h), code_le.mpr le_rfl⟩
  obtain ⟨b, hb, hne⟩ : ∃ b ∈ U, a ⊓ b ≠ ⊥ := by
    by_contra! he
    exact h (disjoint_iff.mpr (by rw [inf_sSup_eq, iSup₂_eq_bot]; exact he))
  let r : Positive B := ⟨a ⊓ b, hne⟩
  exact ⟨code r, mem_deciding.mpr (Or.inr ⟨b, hb, inf_le_right⟩), code_le.mpr inf_le_left⟩

private theorem decide (t : Frame B) (hp : (poset B).P ∈ t.s.carrier)
    (hl : (poset B).le ∈ t.s.carrier) {U : Set B} (hd : deciding U ∈ t.s.carrier)
    (hw : t.w (sSup U)) :
    ∃ q : Positive B, code q ∈ t.s.carrier ∧ t.s.π (code q) ∈ t.G ∧
      ∃ b ∈ U, BooleanForcing.val q ≤ b := by
  obtain ⟨q, hq, hg, hD⟩ := meet_dense t hp hl hd (dense_deciding U)
  refine ⟨q, hq, hg, (mem_deciding.mp hD).resolve_left fun h => ?_⟩
  have hm : t.w (BooleanForcing.val q ⊓ sSup U) := by
    rw [map_inf]
    exact ⟨t.extendsGeneric _ hq hg, hw⟩
  rw [disjoint_iff.mp h, map_bot] at hm
  exact hm

/-- The ambient evaluation recovers the entire generic on the visible conditions. -/
theorem eventually_generic :
    ∀ᶠ t in frames B, ∀ q : Positive B, code q ∈ t.s.carrier →
      (t.w (BooleanForcing.val q) ↔ t.s.π (code q) ∈ t.G) := by
  filter_upwards [eventually_frame (eventually_mem (poset B).P),
    eventually_frame (eventually_mem (poset B).le),
    eventually_frame (eventually_at (⟨code, code_injective⟩ : Positive B ↪ ZFSet.{u})
      fun q => deciding {BooleanForcing.val q})] with t hp hl hf q hq
  refine ⟨fun hw => ?_, t.extendsGeneric q hq⟩
  obtain ⟨r, hr, hg, b, hb, hle⟩ := decide t hp hl (hf q hq) (by simpa using hw)
  rw [Set.mem_singleton_iff.mp hb] at hle
  exact t.generic.upward hg (t.restrict.1.symm ▸ (t.s.mem_iff hq).mpr (code_mem q))
    ((restrict_code_le t.restrict hr hq).mpr hle)

/-- A property holding at points under countably many requirements holds
simultaneously at all visible arguments, in every sufficiently closed frame. -/
theorem eventually_point {A : Type v} (e : A ↪ ZFSet.{u}) (F : A → Point B → Prop)
    (h : ∀ a, ∀ᶠ w in Point.evaluations B, F a w) :
    ∀ᶠ t in frames B, ∀ a, e a ∈ t.s.carrier → F a t.w := by
  have hex (a : A) : ∃ T : Set (Set B), T.Countable ∧
      ∀ w, (∀ U ∈ T, Point.Takes w U) → F a w := h a
  choose T ht hmeet using hex
  filter_upwards [eventually_frame (eventually_mem (poset B).P),
    eventually_frame (eventually_mem (poset B).le),
    eventually_frame (eventually_many e (fun a => deciding '' T a) fun a => (ht a).image _)]
    with t hp hl hf a ha
  refine hmeet a t.w fun U hU hw => ?_
  obtain ⟨q, hq, hg, b, hb, hle⟩ :=
    decide t hp hl (hf a ha (Set.mem_image_of_mem _ hU)) hw
  exact ⟨b, hb, OrderHomClass.mono t.w hle (t.extendsGeneric q hq hg)⟩

/-- In a ccc algebra the witnesses to joins can also be chosen in the hull. -/
theorem eventually_join_visible {A : Type v} {I : Type w} (hc : BooleanCCC B)
    (e : A ↪ ZFSet.{u}) (d : I → ZFSet.{u}) (F : A → I → B) :
    ∀ᶠ t in frames B, ∀ a, e a ∈ t.s.carrier →
      (t.w (⨆ i, F a i) ↔ ∃ i, d i ∈ t.s.carrier ∧ t.w (F a i)) := by
  choose T ht hsup using fun a => hc.countable_iSup (F a)
  have he (a : A) : (⨆ i, F a i) = ⨆ i : T a, F a i := by
    refine le_antisymm (iSup_le fun i => (hsup a i).trans ?_) (iSup_le fun i => le_iSup _ i.val)
    exact iSup₂_le fun j hj => le_iSup (fun i : T a => F a i) ⟨j, hj⟩
  filter_upwards [eventually_frame (eventually_many e (fun a => d '' T a)
    fun a => (ht a).image _), eventually_point e _ (fun a =>
      Point.eventually_iSup fun i : T a => F a i)] with t hf hw a ha
  constructor
  · intro h
    rw [he] at h
    obtain ⟨i, hi⟩ := (hw a ha).mp h
    exact ⟨i, hf a ha (Set.mem_image_of_mem d i.property), hi⟩
  · rintro ⟨i, -, hi⟩
    exact OrderHomClass.mono t.w (le_iSup _ i) hi

end TopologyByExample.Forcing.Reflection
