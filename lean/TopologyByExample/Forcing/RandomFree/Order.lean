/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Conditions
public import TopologyByExample.Forcing.FarRelationRows.Components
public import TopologyByExample.Forcing.Poset.Basic

/-!
# Forcing with finite sets and promises

Strengthening a condition adds points and promises. In particular,
the union of two conditions is a common extension as soon as each of
the original promises still admits an assignment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

variable {T θ p q : ZFSet.{u}}

/-- The forcing order, by reverse inclusion in both coordinates. -/
def order (ht : T ∈ V) (hθ : θ ∈ W) : ForcingPoset V where
  P := conditions V T θ
  le := ZFSet.pairSep (fun p q ↦ fst q ⊆ fst p ∧ snd q ⊆ snd p)
    (conditions V T θ) (conditions V T θ)
  one := ZFSet.pair ∅ ∅
  P_mem := conditions_mem ht hθ
  le_mem := pairSep_mem (P := fun p q ↦ fst q ⊆ fst p ∧ snd q ⊆ snd p) (DefinablePred.and
    (.subset' (defTerm_fst (.var 1)) (defTerm_fst (.var 0)))
    (.subset' (defTerm_snd (.var 1)) (defTerm_snd (.var 0))))
    (conditions_mem ht hθ) (conditions_mem ht hθ)
  one_mem := pair_mem (empty_mem V) (empty_mem V)
  one_mem_P := mem_conditions.mpr (empty_condition ht)
  le_subset := by
    intro z hz
    obtain ⟨p, hp, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl p hp := pair_mem_pairSep.mpr ⟨hp, hp, fun _ h ↦ h, fun _ h ↦ h⟩
  le_trans := by
    intro p q r h h'
    obtain ⟨hp, -, hs, hf⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hr, ht, hg⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr, fun _ h ↦ hs (ht h), fun _ h ↦ hf (hg h)⟩
  le_one p hp := pair_mem_pairSep.mpr ⟨hp, mem_conditions.mpr (empty_condition ht),
    by rw [fst_pair]; exact ZFSet.empty_subset _,
    by rw [snd_pair]; exact ZFSet.empty_subset _⟩


/-- Any element of the order encodes a condition. -/
theorem decode (hp : p ∈ conditions V T θ) :
    Condition V T θ (fst p) (snd p) ∧ ZFSet.pair (fst p) (snd p) = p := by
  obtain ⟨s, -, F, -, rfl, h⟩ := ZFSet.mem_pairSep.mp hp
  rw [fst_pair, snd_pair]
  exact ⟨h, rfl⟩

/-- Both projections grow as the condition is strengthened. -/
theorem le_iff {ht : T ∈ V} {hθ : θ ∈ W} :
    (order ht hθ).Le p q ↔ p ∈ (order ht hθ).P ∧ q ∈ (order ht hθ).P ∧
      fst q ⊆ fst p ∧ snd q ⊆ snd p := pair_mem_pairSep

/-- The finite point set of any element of the order. -/
theorem label (hp : p ∈ conditions V T θ) :
    fst p ∈ finSubsetsIn V W ∧ Good V T (fst p) :=
  ⟨(decode hp).1.points, (decode hp).1.good⟩

/-- Two conditions have a common extension if the enlarged point set honours
the promises of each condition. -/
theorem compatible {ht : T ∈ V} {hθ : θ ∈ W}
    (hp : p ∈ (order ht hθ).P) (hq : q ∈ (order ht hθ).P)
    (h : ∀ d t k, ZFSet.pair d (ZFSet.pair t k) ∈ snd p ∪ snd q →
      Fits (fst p ∪ fst q) d t k ZFSet.omega) : (order ht hθ).Compat p q := by
  have a := (decode hp).1
  have b := (decode hq).1
  have c : Condition V T θ (fst p ∪ fst q) (snd p ∪ snd q) := by
    refine ⟨union_mem_finSubsetsIn aleph1In_mem a.points b.points, fun x hx ↦ ?_,
      union_mem_finSubsetsIn (promises_mem ht) a.tasks b.tasks, fun β hb ↦ ?_, h⟩
    · exact (ZFSet.mem_union.mp hx).elim (a.above x) (b.above x)
    · exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hb).imp (a.columns β) (b.columns β))
  have hr : ZFSet.pair (fst p ∪ fst q) (snd p ∪ snd q) ∈ (order ht hθ).P :=
    mem_conditions.mpr c
  refine ⟨_, hr, le_iff.mpr ⟨hr, hp, ?_⟩, le_iff.mpr ⟨hr, hq, ?_⟩⟩ <;>
    rw [fst_pair, snd_pair]
  · exact ⟨fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx), fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)⟩
  · exact ⟨fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx), fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩

end TopologyByExample.Forcing.RandomFree
