/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Cocardinal
public import TopologyByExample.Theorems.FilterWords.Stars
public import TopologyByExample.Theorems.SparseTwin046

/-!
# Reading a finite string of Fortissimo coordinates

A letter moves to a child, and the extra point ends the walk.
The resulting finite-depth map is continuous when filter members
have countable complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- Follow letters until reaching the distinguished stopping symbol. -/
def walk : (n : ℕ) → Tree F → (Fin n → Fortissimo ι) → Tree F
  | 0,s,_ => s
  | n+1,s,x => Fortissimo.rec (C := fun _ ↦ Tree F) s
      (fun a ↦ walk n (ext a s) (Fin.tail x)) (x 0)

/-- Stopping immediately leaves the word untouched. -/
theorem walk_stop {n : ℕ} (s : Tree F) {x : Fin (n + 1) → Fortissimo ι}
    (h : x 0 = Fortissimo.point) : walk (n + 1) s x = s := by
  rw [walk,h]
  rfl

/-- The first letter determines the next node. -/
theorem walk_child {n : ℕ} (s : Tree F) {x : Fin (n + 1) → Fortissimo ι} {a : ι}
    (h : x 0 = Fortissimo.some a) : walk (n + 1) s x = walk n (ext a s) (Fin.tail x) := by
  rw [walk,h]
  rfl

/-- Walking from a node stays in its cone. -/
theorem walk_mem_cone (n : ℕ) (s : Tree F) (x : Fin n → Fortissimo ι) :
    walk n s x ∈ cone s := by
  induction n generalizing s with
  | zero => exact self_mem_cone _
  | succ n ih =>
    cases h : x 0 with
    | point =>
      rw [walk_stop s h]
      exact self_mem_cone _
    | coe a =>
      rw [walk_child s h]
      exact cone_subset (ext_mem_cone _ _) (ih _ _)

/-- All targets at distance at most the number of steps are attained. -/
theorem walk_reaches (n : ℕ) {s t : Tree F} (ht : t ∈ cone s)
    (hl : List.length t ≤ List.length s + n) :
    ∃ x : Fin n → Fortissimo ι, walk n s x = t := by
  induction n generalizing s with
  | zero =>
    exact ⟨fun _ ↦ Fortissimo.point,List.IsSuffix.eq_of_length ht (le_antisymm (length_le ht) hl)⟩
  | succ n ih =>
    by_cases he : t = s
    · exact ⟨fun _ ↦ Fortissimo.point,(walk_stop s rfl).trans he.symm⟩
    obtain ⟨a,ha⟩ := exists_ext ht he
    obtain ⟨x,hx⟩ := ih ha (by change List.length t ≤ List.length s + 1 + n; omega)
    let y : Fin (n + 1) → Fortissimo ι := Fin.cons (Fortissimo.some a) x
    have hy : y 0 = Fortissimo.some a := by simp [y]
    refine ⟨y,?_⟩
    rw [walk_child s hy]
    simpa [y] using hx

/-- At a stop symbol the allowed child cones give a neighbourhood
of the first coordinate. At any other symbol, keep that coordinate
fixed and use continuity on the remaining coordinates. -/
theorem continuous_walk (h : cocountable ≤ F) (n : ℕ) (s : Tree F) :
    Continuous (walk n s) := by
  induction n generalizing s with
  | zero => exact continuous_const
  | succ n ih =>
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    change walk (n + 1) s x ∈ U at hx
    have hc : Continuous (fun z : Fin (n + 1) → Fortissimo ι ↦ z 0) := continuous_apply _
    cases he : x 0 with
    | point =>
      rw [walk_stop s he] at hx
      let A := allowed s U
      let V := insert Fortissimo.point (Fortissimo.some '' A)
      have ha : Aᶜ.Countable := mem_cocountable.mp (h (allowed_mem hu hx))
      have hv : IsOpen V := by
        refine Fortissimo.isOpen_iff.mpr fun _ ↦ ha.mono ?_
        intro a hn hm
        exact hn (Or.inr ⟨a,hm,rfl⟩)
      have hm : x 0 ∈ V := Or.inl he
      filter_upwards [(hv.preimage hc).mem_nhds hm] with y hy
      change walk (n + 1) s y ∈ U
      rcases hy with hy | ⟨a,ha,hy⟩
      · rwa [walk_stop s hy]
      rw [walk_child s hy.symm]
      exact ha (walk_mem_cone _ _ _)
    | coe a =>
      rw [walk_child s he] at hx
      have ht : Continuous (fun z : Fin (n + 1) → Fortissimo ι ↦ Fin.tail z) :=
        continuous_pi fun i ↦ continuous_apply i.succ
      have hv := (Fortissimo.isOpen_singleton_some a).preimage hc
      filter_upwards [hv.mem_nhds he,(hu.preimage ((ih _).comp ht)).mem_nhds hx] with y hy hm
      change walk (n + 1) s y ∈ U
      rwa [walk_child s hy]

end TopologyByExample.FilterTree
