/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondCardinal
public import TopologyByExample.Spaces.AlphaTwoDiamondFinite
import TopologyByExample.Theorems.DiamondArrays

/-!
# Predicting tables on finite active inputs

A single club of closure points suffices to ensure that both inputs and
outputs occur in time. The entries on finite active supports can then
be read from the ordinary diamond guesses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

open scoped Cardinal

variable {A B : Type} {U : I → Set A} {V : I → Set B}

theorem finite_time (hm : Monotone U) (h : ∀ x, ∃ i, x ∈ U i) (d : Finset A) :
    ∃ i, ↑d ⊆ U i := by
  classical
  induction d using Finset.induction_on with
  | empty => exact ⟨Classical.arbitrary I,by simp⟩
  | @insert x d _ ih =>
    obtain ⟨i,hi⟩ := ih
    obtain ⟨j,hj⟩ := h x
    exact ⟨max i j,by
      rw [Finset.coe_insert]
      exact insert_subset (hm (le_max_right _ _) hj) (hi.trans (hm (le_max_left _ _)))⟩

theorem finite_before (hm : Monotone U) {b a : I} (hb : b < a)
    (h : ∀ x ∈ U a, ∃ i < a, x ∈ U i) (d : Finset A) (hd : ↑d ⊆ U a) :
    ∃ i < a, ↑d ⊆ U i := by
  classical
  induction d using Finset.induction_on with
  | empty => exact ⟨b,hb,by simp⟩
  | @insert x d _ ih =>
    rw [Finset.coe_insert, insert_subset_iff] at hd
    obtain ⟨i,hi,hs⟩ := ih hd.2
    obtain ⟨j,hj,hx⟩ := h _ hd.1
    exact ⟨max i j,max_lt hi hj,by
      rw [Finset.coe_insert]
      exact insert_subset (hm (le_max_right _ _) hx) (hs.trans (hm (le_max_left _ _)))⟩

/-- A table guesses all old inputs simultaneously and the answers are old. -/
def Predicts (U : I → Set A) (V : I → Set B)
    (G : I → ℕ → Finset A → B) : Prop :=
  ∀ T : ℕ → Finset A → B, ∃ a, ∀ n, ∀ d : Finset A, ↑d ⊆ U a →
    G a n d = T n d ∧ T n d ∈ V a

theorem predict [Nonempty B] (h : Diamond) (hb : Cardinal.mk B ≤ 𝔠)
    (hc : ∀ a, (U a).Countable) (hm : Monotone U)
    (hl : ∀ a b, b < a → Order.IsSuccLimit a → ∀ x ∈ U a, ∃ i < a, x ∈ U i)
    (hv : Monotone V) (ha : ∀ y, ∃ i, y ∈ V i) :
    ∃ G, Predicts U V G := by
  classical
  obtain ⟨code⟩ := table_embedding h hb
  obtain ⟨D⟩ := h
  choose e he using fun a ↦ fins_enum (hc a)
  let hit (a : I) (n : ℕ) (d : Finset A) (v : B) := ∃ i < a, ∃ m,
    (e i m).val = d ∧ code ((n,m),i,i,v) ∈ D.guess a
  let G (a : I) (n : ℕ) (d : Finset A) :=
    if h : ∃ v, hit a n d v then h.choose else Classical.arbitrary B
  refine ⟨G,fun T ↦ ?_⟩
  choose age hage using ha
  let x (p : ℕ × ℕ) (i _ : I) := T p.1 (e i p.2).val
  choose f hf using fun i ↦ exists_bound_of_countable
    (countable_range fun p : ℕ × ℕ ↦ age (x p i i))
  have hcf : Order.cof I ≠ ℵ₀ := by
    simpa only [I, OmegaOne, RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hC : IsClub {a | ∀ i < a, f i < a} :=
    IsClub.diag hcf fun i ↦ isClub_Ioi (f i)
  let b := Classical.arbitrary I
  obtain ⟨a,⟨ha,hb⟩,hal,hx⟩ := D.guess_arrays code x (hC.inter hcf (isClub_Ioi b))
  refine ⟨a,fun n d hd ↦ ?_⟩
  obtain ⟨i,hi,hdi⟩ := finite_before hm hb (hl a b hb hal) d hd
  obtain ⟨m,hm⟩ := he i ⟨d,hdi⟩
  have hval : (e i m).val = d := congrArg Subtype.val hm
  have heq : x (n,m) i i = T n d := by dsimp only [x]; rw [hval]
  have hh : ∃ v, hit a n d v :=
    ⟨_,i,hi,m,hval,(hx (n,m) i hi i hi _).mpr heq.symm⟩
  constructor
  · unfold G
    rw [dite_eq_left hh]
    obtain ⟨j,hj,l,hv,hg⟩ := hh.choose_spec
    exact ((hx (n,l) j hj j hj _).mp hg).trans (by dsimp only [x]; rw [hv])
  · rw [← heq]
    exact hv (le_of_lt ((hf i ⟨(n,m),rfl⟩).trans (ha i hi))) (hage _)

end TopologyByExample.Alpha.DiamondGroup
