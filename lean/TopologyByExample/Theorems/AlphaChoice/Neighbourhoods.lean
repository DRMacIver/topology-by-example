/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.History
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
import Mathlib.Data.List.OfFn

/-!
# Duality with the neighbourhood game

At a Fréchet–Urysohn point, prescribing a sequential neighbourhood
at every history is precisely the neighbourhood player's task in the
definition of a W-space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Choice

variable {X : Type*}

private theorem reverse_ofFn (a : ℕ → X) (n : ℕ) :
    (List.ofFn (past a n)).reverse = Games.past a n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [List.ofFn_succ', List.concat_eq_append, List.reverse_append, Games.past]
    change [a n] ++ (List.ofFn (past a n)).reverse = _
    rw [ih]
    rfl

private theorem history_tuple (a : ℕ → X) (n : ℕ) :
    List.equivSigmaTuple (Games.past a n).reverse = ⟨n, past a n⟩ := by
  rw [← reverse_ofFn, List.reverse_reverse]
  exact List.equivSigmaTuple.apply_symm_apply ⟨n, past a n⟩

variable [TopologicalSpace X]

/-- A winning neighbourhood player gives the responder a strategy
against offers, without any further hypothesis on X. -/
theorem history_of_w [hw : WSpace X] (x : X) : History x := by
  obtain ⟨U, hu, he⟩ := hw.out x
  let V (t : Σ n, Fin n → X) := U t.1 t.2
  apply forces_iff.mpr
  refine ⟨fun l ↦ V (List.equivSigmaTuple l.reverse),
    fun _ ↦ meets_of_mem_nhds (hu _ _), fun u hm ↦ he u fun n ↦ ?_⟩
  have h : u n ∈ V (List.equivSigmaTuple (Games.past u n).reverse) := hm n
  rw [history_tuple] at h
  exact h

/-- With Fréchet–Urysohn closure, responder strategies at every point
characterize W-spaces. -/
theorem history_iff_w [FrechetUrysohnSpace X] : (∀ x : X, History x) ↔ WSpace X := by
  refine ⟨fun h ↦ ⟨fun x ↦ ?_⟩, fun _ ↦ history_of_w⟩
  obtain ⟨V, hv, hw⟩ := forces_iff.mp (h x)
  refine ⟨fun _ t ↦ V (List.ofFn t).reverse, fun _ _ ↦ (hv _).mem_nhds,
    fun a ha ↦ hw a fun n ↦ ?_⟩
  rw [← reverse_ofFn]
  exact ha n

end TopologyByExample.Alpha.Choice
