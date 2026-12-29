/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Columns

/-!
# Conditions for selecting good sets

A promise consists of an approximated relation, a finite set of exempt
points, and a lower bound on the slots available. A condition is a
finite set of points above a fixed ordinal together with finitely many
promises. Each selected point adds its column to the promises.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

/-- The possible promises, before imposing the assignment requirement. -/
abbrev promises (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (relations V T) (ZFSet.prod (finSubsetsIn V (aleph1In V)) ZFSet.omega)

/-- The internal certificate of an assignment for each promise, using slots below `m`. -/
def Respects (V : Set ZFSet.{u}) [TransitiveModel V] (T s F m : ZFSet.{u}) : Prop :=
  ∀ d ∈ relations V T, ∀ t ∈ finSubsetsIn V (aleph1In V), ∀ k ∈ ZFSet.omega,
    ZFSet.pair d (ZFSet.pair t k) ∈ F → k ⊆ m ∧
      ∃ G ∈ finSubsetsIn V (ZFSet.prod (aleph1In V) ZFSet.omega),
        ∀ x ∈ s, x ∉ t → ∃ n ∈ ZFSet.omega, k ⊆ n ∧ n ∈ m ∧ ZFSet.pair x n ∉ d ∧
          ZFSet.pair x n ∈ G ∧ ∀ y ∈ s, y ∉ t → ZFSet.pair y n ∈ G → x = y

/-- A finite condition with one assignment for each promise. -/
structure Condition (V : Set ZFSet.{u}) [TransitiveModel V] (T θ s F : ZFSet.{u}) : Prop where
  /-- The selected points. -/
  points : s ∈ finSubsetsIn V (aleph1In V)
  /-- Only points beyond the initial bound may be selected. -/
  above : ∀ x ∈ s, θ ∈ x
  /-- The obligations on this and all future point sets. -/
  tasks : F ∈ finSubsetsIn V (promises V T)
  /-- The column of each selected point is a promise with no exemptions. -/
  columns : ∀ β ∈ s, ZFSet.pair (column V T β) (ZFSet.pair ∅ ∅) ∈ F
  /-- All the promises are satisfied. -/
  fits : ∀ d t k, ZFSet.pair d (ZFSet.pair t k) ∈ F → Fits s d t k ZFSet.omega

/-- The set of conditions. -/
def conditions (V : Set ZFSet.{u}) [TransitiveModel V] (T θ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (Condition V T θ) (finSubsetsIn V (aleph1In V))
    (finSubsetsIn V (promises V T))

variable {T θ s F d t k m : ZFSet.{u}}

/-- The set of possible promises belongs to the model. -/
theorem promises_mem (ht : T ∈ V) : promises V T ∈ V :=
  prod_mem (relations_mem ht) (prod_mem (finSubsetsIn_mem aleph1In_mem) omega_mem)

/-- Decoding the three parts of a promise. -/
theorem mem_promises :
    ZFSet.pair d (ZFSet.pair t k) ∈ promises V T ↔
      Approximated V T d ∧ t ∈ finSubsetsIn V W ∧ k ∈ ZFSet.omega := by
  rw [promises, ZFSet.pair_mem_prod, mem_relations, ZFSet.pair_mem_prod]

/-- Each obligation of a condition is a promise. -/
theorem Condition.task (h : Condition V T θ s F) (ht : T ∈ V)
    (hx : ZFSet.pair d (ZFSet.pair t k) ∈ F) :
    Approximated V T d ∧ t ∈ finSubsetsIn V W ∧ k ∈ ZFSet.omega :=
  mem_promises.mp (subset_of_mem_finSubsetsIn (promises_mem ht) h.tasks hx)

/-- A condition gives a good set. -/
theorem Condition.good (h : Condition V T θ s F) : Good V T s :=
  fun β hb ↦ h.fits _ _ _ (h.columns β hb)

/-- Testing a pair for membership in the set of conditions. -/
theorem mem_conditions : ZFSet.pair s F ∈ conditions V T θ ↔ Condition V T θ s F :=
  pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨h.points, h.tasks, h⟩⟩

/-- The empty condition. -/
theorem empty_condition (ht : T ∈ V) : Condition V T θ ∅ ∅ :=
  ⟨empty_mem_finSubsetsIn aleph1In_mem, by simp, empty_mem_finSubsetsIn (promises_mem ht),
    by simp, by simp⟩

/-- Equivalence of the internal and external forms of the assignment requirement. -/
theorem respects_iff (ht : T ∈ V) (hs : s ∈ finSubsetsIn V W)
    (hf : F ∈ finSubsetsIn V (promises V T)) :
    Respects V T s F m ↔
      ∀ d t k, ZFSet.pair d (ZFSet.pair t k) ∈ F → k ⊆ m ∧ Fits s d t k m := by
  constructor
  · intro h d t k hx
    obtain ⟨hd, ht, hk⟩ := mem_promises.mp (subset_of_mem_finSubsetsIn (promises_mem ht) hf hx)
    obtain ⟨hk, h⟩ := h d (mem_relations.mpr hd) t ht k hk hx
    exact ⟨hk, (fits_iff aleph1In_mem hs).mpr h⟩
  · intro h d _ t _ k _ hx
    exact ⟨(h d t k hx).1, (fits_iff aleph1In_mem hs).mp (h d t k hx).2⟩

/-- Bounded assignments can be tested uniformly in the point set, promises and bound. -/
theorem def_respects (ht : T ∈ V) : Definable3 V (Respects V T) := by
  have hr := relations_mem ht
  have hw := aleph1In_mem (M := V)
  have hs := finSubsetsIn_mem hw
  have hf := finSubsetsIn_mem (prod_mem hw omega_mem)
  have hω := omega_mem (M := V)
  unfold Respects
  zfdef

/-- The set of all conditions belongs to the model. -/
theorem conditions_mem (ht : T ∈ V) (hθ : θ ∈ W) : conditions V T θ ∈ V := by
  let A := ZFSet.prod W ZFSet.omega
  have hw := aleph1In_mem (M := V)
  have ha : A ∈ V := prod_mem hw omega_mem
  have hθv := trans hw hθ
  have h0 := empty_mem V
  have hω := omega_mem (M := V)
  have hr := relations_mem ht
  have hp := promises_mem ht
  have hd := def_respects ht
  let P (s F : ZFSet.{u}) := (∀ x ∈ s, θ ∈ x) ∧ (∀ β ∈ s, ∃ d ∈ relations V T,
    (∀ z ∈ A, z ∈ d ↔ ZFSet.pair β z ∈ T) ∧ ZFSet.pair d (ZFSet.pair ∅ ∅) ∈ F) ∧
      Respects V T s F ZFSet.omega
  have hP : Definable2 V P := by
    unfold P
    zfdef [hd]
  suffices conditions V T θ =
      ZFSet.pairSep P (finSubsetsIn V W) (finSubsetsIn V (promises V T)) from
    this ▸ pairSep_mem hP (finSubsetsIn_mem hw) (finSubsetsIn_mem hp)
  ext p
  constructor
  · intro h
    obtain ⟨s, hs, F, hf, rfl, hc⟩ := ZFSet.mem_pairSep.mp h
    refine pair_mem_pairSep.mpr ⟨hs, hf, hc.above, fun β hb ↦ ?_,
      (respects_iff ht hs hf).mpr fun d t k hk ↦
        ⟨isOrdinal_omega.isTransitive _ (hc.task ht hk).2.2, hc.fits d t k hk⟩⟩
    refine ⟨_, mem_relations.mpr (approximated_column ht
      (subset_of_mem_finSubsetsIn hw hs hb)), ?_, hc.columns β hb⟩
    exact fun z hz ↦ mem_sectionIn.trans (and_iff_right hz)
  · intro h
    obtain ⟨s, hs, F, hf, rfl, hu, hc, hr⟩ := ZFSet.mem_pairSep.mp h
    refine mem_conditions.mpr ⟨hs, hu, hf, fun β hb ↦ ?_,
      fun d t k hk ↦ ((respects_iff ht hs hf).mp hr d t k hk).2⟩
    obtain ⟨d, hd, he, h⟩ := hc β hb
    have e : d = column V T β := by
      ext z
      rw [mem_sectionIn]
      exact ⟨fun hz ↦ ⟨(mem_relations.mp hd).2.1 hz,
        (he z ((mem_relations.mp hd).2.1 hz)).mp hz⟩, fun h ↦ (he z h.1).mpr h.2⟩
    rwa [← e]

end TopologyByExample.Forcing.RandomFree
