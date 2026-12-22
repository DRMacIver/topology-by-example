/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EndFanMotion
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Contracting the branched tree

Retract all pendant edges onto the spine. The moving threshold then
pushes every point of the spine to the positive end. Every terminal
tail is invariant throughout the motion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.EndFan

open Space SpecializationContractions

private def push (t : EReal) : Space → Space
  | v n | w n _ | s n _ => waitUntil n (v n) t
  | e n => waitUntil (n + 1) (e n) t
  | tip => tip

private theorem continuous_push_left (x : Space) : Continuous (fun t ↦ push t x) := by
  cases x with
  | tip => exact continuous_const
  | e n => exact continuous_waitUntil (by simp [near])
  | _ => exact continuous_waitUntil (mem_near _)

private theorem edge_right (t : EReal) (n : ℤ) :
    push t (e n) ∈ near (push t (v n)) := by
  by_cases h : t < moment (n + 1)
  · rcases lt_trichotomy t (moment n) with ht | rfl | ht
    · simp [push, waitUntil, h, ht, near]
    · simp [push, waitUntil, h, near]
    simp [push, waitUntil, h, ht.not_gt, walk_edge ht h]
  have h' : ¬ t < moment n := fun ht ↦ h (ht.trans (moment_lt n))
  simp [push, waitUntil, h, h']

private theorem edge_left (t : EReal) (n : ℤ) :
    push t (e (n - 1)) ∈ near (push t (v n)) := by
  by_cases h : t < moment n
  · simp [push, waitUntil, h, near]
  simp [push, waitUntil, h]

private theorem push_near (t : EReal) (x y : Space) (h : y ∈ near x) :
    push t y ∈ near (push t x) := by
  cases x with
  | v n =>
    simp only [near, mem_union, mem_insert_iff, mem_singleton_iff, mem_range] at h
    rcases h with (rfl | rfl | rfl) | ⟨k, rfl⟩
    · exact mem_near _
    · exact edge_left t n
    · exact edge_right t n
    · exact mem_near _
  | w n k =>
    rcases (show y = w n k ∨ y = s n k from h) with rfl | rfl <;> exact mem_near _
  | _ => simp only [near, mem_singleton_iff] at h; rw [h]; exact mem_near _

private theorem wait_tail {m n : ℤ} {z : Space} (hm : m ≤ n) (hz : z ∈ tail m)
    (t : EReal) : waitUntil n z t ∈ tail m := by
  unfold waitUntil
  split
  · exact hz
  · exact walk_tail ((moment_mono.monotone hm).trans (le_of_not_gt ‹_›))

private theorem push_tail (m : ℤ) (t : EReal) (x : Space) (h : x ∈ tail m) :
    push t x ∈ tail m := by
  cases x with
  | tip => exact h
  | e n => exact wait_tail (m := m) (n := n + 1) h h t
  | v n | w n _ | s n _ => exact wait_tail (m := m) (n := n) (z := v n) h h t

private theorem push_continuous : Continuous (Function.uncurry push) := by
  refine continuous_def.mpr fun U ho ↦ isOpen_prod_iff.mpr ?_
  intro t x hx
  change push t x ∈ U at hx
  by_cases h : x = tip
  · subst x
    obtain ⟨m, hm⟩ := ho.2 hx
    exact ⟨univ, tail m, isOpen_univ, tail_open m, trivial, trivial,
      fun p hp ↦ hm (push_tail m p.1 p.2 hp.2)⟩
  exact ⟨_, near x, ho.preimage (continuous_push_left x), near_open h, hx, mem_near _,
    fun p hp ↦ near_sub ho hp.1 (push_near p.1 x p.2 hp.2)⟩

private def fold : Space → Space
  | w n k => s n k
  | z => z

private def first : C(Space, Space) := by
  refine ⟨fold, continuous_def.mpr fun U hu ↦ ⟨?_, ?_⟩⟩
  · intro x hx y hy
    apply near_sub hu (show fold x ∈ U from hx)
    cases x <;> cases y <;> simp_all [fold, near]
  · intro h
    obtain ⟨m, hm⟩ := hu.2 h
    refine ⟨m, fun x hx ↦ hm ?_⟩
    cases x <;> exact hx

private def second : C(Space, Space) :=
  ⟨push ⊥, push_continuous.comp (continuous_const.prodMk continuous_id)⟩

private theorem folded : (ContinuousMap.id Space).Homotopic second := by
  have left : first.Homotopic (ContinuousMap.id Space) := by
    refine homotopic_of_specializes fun x ↦
      specializes_iff_forall_open.mpr fun _ hu hx ↦ near_sub hu hx ?_
    cases x <;> simp [first, fold, near]
  refine left.symm.trans (homotopic_of_specializes fun x ↦
    specializes_iff_forall_open.mpr fun _ hu hx ↦ near_sub hu hx ?_)
  have hb (n : ℤ) : (⊥ : EReal) < moment n := EReal.bot_lt_coe _
  change fold x ∈ near (push ⊥ x)
  cases x <;> simp [push, waitUntil, hb, fold, near]

/-- Fold each branch onto its vertex and push the entire spine towards the end. -/
theorem contractible : ContractibleSpace Space := by
  refine (contractible_iff_id_nullhomotopic Space).mpr ⟨tip, folded.trans ⟨?_⟩⟩
  refine { toFun := fun p ↦ push (clock p.1) p.2
           continuous_toFun := push_continuous.comp
             ((clock.continuous.comp continuous_fst).prodMk continuous_snd)
           map_zero_left := fun x ↦ by rw [clock.source]; rfl
           map_one_left := fun x ↦ ?_ }
  cases x <;> simp [push, waitUntil, walk]

end TopologyByExample.EndFan
