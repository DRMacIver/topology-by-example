/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsWindows
public import TopologyByExample.Theorems.PointGames
public import Mathlib.SetTheory.Cardinal.Cofinality.Basic

/-!
# A finite-window strategy on unrestricted prefixes

With uncountable cofinality the requirements of a play involve only
a bounded part of the index. For all binary rows the resulting bits
specify a prefix belonging to every window played.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace Cardinal Order

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L]

/-- Play a finite window inside the marked neighbourhood. -/
theorem choquet (hL : ℵ₀ < Order.cof L) :
    StronglyChoquetSpace (Point (univ : Set (L → Bool))) := by
  classical
  refine StronglyChoquetSpace.tactic
    (fun _ x _ V ↦ ∃ F, V = window univ F x.bit) (fun _ x U hu ↦ ?_)
    fun x U hu ha hp ↦ ?_
  · obtain ⟨F, hF, hf⟩ := window_mem hu
    exact ⟨_, (window_open _ _).mem_nhds (self_mem hF), hf, F, rfl⟩
  choose V _hv hs he hn using hp
  choose F hF using he
  have hw (m k : ℕ) (h : m < k) : x k ∈ window univ (F m) (x m).bit :=
    hF m ▸ hn m (ha h (mem_of_mem_nhds (hu k)))
  let B := ⋃ n, (F n : Set L)
  have hb : B.Countable := countable_iUnion fun n ↦ (F n).countable_toSet
  have hnb : ¬ IsCofinal B := fun h ↦
    hL.not_ge ((Order.cof_le h).trans (le_aleph0_iff_set_countable.mpr hb))
  obtain ⟨a, ha'⟩ := not_isCofinal_iff.mp hnb
  let u (i : L) := if h : ∃ n, i ∈ F n then (x h.choose).bit i else false
  refine ⟨truncate a ⟨u, trivial⟩, fun n ↦ hs n ?_⟩
  rw [hF n]
  refine truncate_mem (fun i hi ↦ ha' _ (mem_iUnion.mpr ⟨n, hi⟩)) ?_
  intro i hi
  have he' : ∃ k, i ∈ F k := ⟨n, hi⟩
  let k := max he'.choose n + 1
  have h₁ : he'.choose < k := Nat.lt_succ_of_le (le_max_left _ _)
  have h₂ : n < k := Nat.lt_succ_of_le (le_max_right _ _)
  have h₃ := (hw he'.choose k h₁ i he'.choose_spec).2
  exact (show u i = (x he'.choose).bit i from dite_eq_left he').trans
    (h₃.symm.trans (hw n k h₂ i hi).2)

end TopologyByExample.InitialRows
