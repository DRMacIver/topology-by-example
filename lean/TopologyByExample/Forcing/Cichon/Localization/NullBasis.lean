/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.Singleton
public import TopologyByExample.Forcing.Cichon.Localization.Equivalence

/-!
# A basis for the Boolean-valued null ideal

The reductions between null inclusion and localization give countable
directedness and properness. A countable list of reals is caught by the
slalom taking the first n + 1 entries at coordinate n. Conversely, each
slalom admits a real avoiding it everywhere. Applying the explicit witness
for the second reduction produces a point outside any prescribed null code.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

open Filter hiding map_bot map_top

namespace TopologyByExample.Forcing.Cichon

open Preparation Cichon.Localization Point

variable {B : Type u} [CompleteBooleanAlgebra B]

private theorem slalom_first (n : ℕ) (v : Fin (n + 1) → ℕ) :
    ∃ k, ∀ i, v i ∈ (slalom n k).val := by
  have h : (Finset.univ.image v).card ≤ n + 1 :=
    Finset.card_image_le.trans (by simp)
  obtain ⟨k, hk⟩ := slalom_onto n ⟨_, h⟩
  refine ⟨k, fun i ↦ ?_⟩
  rw [hk]
  exact Finset.mem_image_of_mem v (Finset.mem_univ i)

/-- A countable list of real names admits one slalom catching each member. -/
theorem localization_countable (x : ℕ → RealName B) : ∃ z, ∀ i, rel 0 (x i) z = ⊤ := by
  let f (w : Point B) (n : ℕ) := fun i : Fin (n + 1) ↦ real w (x i) n
  have hf (n : ℕ) : Readable fun w ↦ f w n :=
    Readable.function fun i ↦ readable_read (x i n)
  obtain ⟨z, hz⟩ := real_name
    (f := fun w n ↦ (slalom_first n (f w n)).choose)
    fun n ↦ (hf n).map (fun v ↦ (slalom_first n v).choose)
  refine ⟨z, fun i ↦ top_unique (le_of_eventually ?_)⟩
  filter_upwards [hz, eventually_localized (x i) z] with w hw hl _
  apply hl.mpr
  rw [hw]
  exact ⟨i, fun n hn ↦ (slalom_first n (f w n)).choose_spec ⟨i, Nat.lt_succ_of_le hn⟩⟩

/-- For every slalom there is a name which misses it everywhere. -/
theorem localization_escape (z : RealName B) : ∃ x, rel 0 x z = ⊥ := by
  choose d hd using fun n k ↦ Infinite.exists_notMem_finset (slalom n k).val
  obtain ⟨x, hx⟩ := real_name (f := fun w n ↦ d n (real w z n))
    fun n ↦ (readable_read (z n)).map (d n)
  refine ⟨x, bot_unique (le_of_eventually ?_)⟩
  filter_upwards [hx, eventually_localized x z] with w hw hl hm
  obtain ⟨N, hN⟩ := hl.mp hm
  rw [hw] at hN
  exact (hd N _ (hN N le_rfl)).elim

/-- One code covers the union of a countable family of coded null sets. -/
theorem nullSet_countable (x : ℕ → RealName B) :
    ∃ z, ∀ i y, nullSet (x i) y ≤ nullSet z y := by
  obtain ⟨f, g, h⟩ := subNull_tukey_localization (B := B)
  obtain ⟨a, ha⟩ := localization_countable (fun i ↦ f (x i))
  exact ⟨g a, fun i ↦ subNull_top.mp (top_unique ((ha i).ge.trans (h _ _)))⟩

/-- Each null code misses a specific name on the entire algebra. -/
theorem nullSet_missed (z : RealName B) : ∃ y, nullSet z y = ⊥ := by
  obtain ⟨a, ha⟩ := real_name (f := fun w ↦ response (real w z)) (readable_response z)
  obtain ⟨x, hx⟩ := localization_escape a
  obtain ⟨y, hy⟩ := real_name (f := fun w ↦ witness (real w x) (real w z)) (readable_witness x z)
  refine ⟨y, bot_unique (le_of_eventually ?_)⟩
  filter_upwards [ha, hy, eventually_localized x a, eventually_visits z y] with w h' hw hl hv h
  rw [hx, map_bot, h'] at hl
  rw [hw] at hv
  rw [map_bot]
  exact hl.mpr (by_contra fun hn ↦ (witness_spec hn).2 (hv.mp h))

theorem nullSet_proper (z : RealName B) : (⨅ y, nullSet z y) = ⊥ := by
  obtain ⟨y, hy⟩ := nullSet_missed z
  exact bot_unique ((iInf_le _ y).trans hy.le)

end TopologyByExample.Forcing.Cichon
