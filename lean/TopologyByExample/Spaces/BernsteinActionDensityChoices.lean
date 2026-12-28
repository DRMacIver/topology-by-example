/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinActionCoordinates
public import Mathlib.Topology.Perfect

/-!
# Fresh values in countably many neighbourhoods

A neighbourhood in a perfect T₁ space still contains a point after any finite deletion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinAction

variable {Y : Type} [TopologicalSpace Y] [T1Space Y] [PerfectSpace Y]

theorem fresh {y : Y} {U : Set Y} (hu : U ∈ 𝓝 y) {F : Set Y} (hf : F.Finite) :
    ∃ z ∈ U, z ∉ F := by
  let W := interior U \ (F \ {y})
  have hw : IsOpen W := isOpen_interior.sdiff hf.sdiff.isClosed
  have hy : y ∈ W := ⟨mem_interior_iff_mem_nhds.mpr hu, fun h ↦ h.2 rfl⟩
  obtain ⟨z, hz, he⟩ := (dense_compl_singleton y).inter_open_nonempty _ hw ⟨_, hy⟩
  exact ⟨z, interior_subset hz.1, fun h ↦ hz.2 ⟨h, he⟩⟩

theorem distinct_choices {y : ℕ → Y} {U : ℕ → Set Y} (hu : ∀ n, U n ∈ 𝓝 (y n)) :
    ∃ z : ℕ → Y, Injective z ∧ ∀ n, z n ∈ U n := by
  choose step hs using fun n (u : ∀ i, i < n → Y) ↦ fresh (hu n)
    (finite_range fun i : Fin n ↦ u i.val i.isLt)
  let w := wellFounded_lt.fix (C := fun _ : ℕ ↦ Y) step
  have hw (n) : w n ∈ U n ∧ ∀ m < n, w m ≠ w n := by
    have heq : w n = step n (fun i _ ↦ w i) :=
      WellFounded.fix_eq wellFounded_lt (C := fun _ : ℕ ↦ Y) step n
    rw [heq]
    exact ⟨(hs n (fun i _ ↦ w i)).1, fun m hm h ↦
      (hs n (fun i _ ↦ w i)).2 ⟨⟨m, hm⟩, h⟩⟩
  refine ⟨w, ?_, fun n ↦ (hw n).1⟩
  intro n m h
  rcases lt_trichotomy n m with h' | h' | h'
  · exact ((hw m).2 n h' h).elim
  · exact h'
  · exact ((hw n).2 m h' h.symm).elim

end TopologyByExample.BernsteinAction
