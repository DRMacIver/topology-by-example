/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PoolSchedule
import Mathlib.Data.Set.FiniteExhaustion

/-!
# Finite exhaustions for stationary schedules

Code each finite request and lower bound by an endpoint. Its stationary
set of stages contains a stage above the request, where the exhaustion
can be started sufficiently late. On active stages a cofinal ladder
provides the gates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order Filter
open scoped Cardinal

namespace TopologyByExample.LabelledLadders

open OrdinalCombinatorics

private theorem requests : ∃ r : I → Finset I × ℕ, Function.Surjective r := by
  have hsize : #(Finset I × ℕ) ≤ #I := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.mk_finset_of_infinite I, Cardinal.mk_mul_aleph0_eq]
  obtain ⟨e⟩ := hsize
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

private theorem gate_of_limit (a : I) (ha : IsSuccLimit a) :
    ∃ g : ℕ → I, (∀ n, g n < a) ∧ ∀ b < a, ∀ᶠ n in atTop, b ≤ g n := by
  obtain ⟨L⟩ := exists_ladder ⟨a, ha⟩
  refine ⟨L.point, L.below, fun b hb ↦ ?_⟩
  obtain ⟨n, hn⟩ := L.cofinal b hb
  exact (eventually_ge_atTop n).mono fun _ h ↦ hn.le.trans (L.strictMono.monotone h)

/-- Stationary sets of limit stages for the endpoints and sufficiently many
inactive stages give all the data of a schedule. -/
theorem exists_schedule_of_stations (active : Set I) (tip : I → I)
    (hl : ∀ a ∈ active, IsSuccLimit a) (hst : ∀ x, IsStationary {a ∈ active | tip a = x})
    (hq : ∀ f : I → I, ∃ a, IsSuccLimit a ∧ a ∉ active ∧ ∀ b < a, f b < a) :
    Nonempty Schedule := by
  classical
  obtain ⟨r, hr⟩ := requests
  let E (a : I) := (to_countable (Iio a)).finiteExhaustion
  let A (a : I) (n : ℕ) := ((E a).finite n).toFinset
  have init (a : I) : ∃ n : ℕ, (r (tip a)).2 ≤ n ∧
      (((r (tip a)).1 : Set I) ⊆ Iio a → (r (tip a)).1 ⊆ A a n) := by
    by_cases h : ((r (tip a)).1 : Set I) ⊆ Iio a
    · have hd : Directed (· ⊆ ·) (E a) :=
        fun i j ↦ ⟨max i j, (E a).mono (le_max_left _ _), (E a).mono (le_max_right _ _)⟩
      obtain ⟨m, hm⟩ := hd.exists_mem_subset_of_finset_subset_biUnion
        (h.trans (E a).iUnion_eq.symm.subset)
      refine ⟨max m (r (tip a)).2, le_max_right _ _,
        fun _ i hi ↦ ((E a).finite _).mem_toFinset.mpr ?_⟩
      exact (E a).mono (le_max_left _ _) (hm hi)
    exact ⟨(r (tip a)).2, le_rfl, fun hx ↦ (h hx).elim⟩
  choose start hle hstart using init
  choose! gate hlt hhigh using fun a ha ↦ gate_of_limit a (hl a ha)
  refine ⟨⟨active, tip, hst, hq, A, ?_, ?_, ?_, start, ?_, gate, hlt, hhigh⟩⟩
  · intro a n i hi
    exact (E a).iUnion_eq.subset (mem_iUnion.mpr ⟨n, ((E a).finite n).mem_toFinset.mp hi⟩)
  · intro a m n hmn i hi
    exact ((E a).finite n).mem_toFinset.mpr
      ((E a).mono hmn (((E a).finite m).mem_toFinset.mp hi))
  · intro a i hi
    obtain ⟨n, hn⟩ := mem_iUnion.mp ((E a).iUnion_eq.symm.subset hi)
    exact ⟨n, ((E a).finite n).mem_toFinset.mpr hn⟩
  intro s k
  obtain ⟨x, hx⟩ := hr (s, k)
  obtain ⟨a, ⟨_, htip⟩, ha⟩ := hst x (isClub_Ioi (s.sup id))
  have hi := hstart a
  have hk := hle a
  rw [htip, hx] at hi hk
  exact ⟨a, hi fun i h ↦ (Finset.le_sup (f := id) h).trans_lt ha, hk⟩

end TopologyByExample.LabelledLadders
