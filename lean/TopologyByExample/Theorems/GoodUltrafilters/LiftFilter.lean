/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GoodUltrafilters.Fibers
public import TopologyByExample.Theorems.GoodUltrafilters.Regular
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Filter.Bases.Basic

/-!
# Starting filter for a regular lifting

The starting filter prescribes the first coordinate and requires that the
third coordinate eventually includes any fixed finite set. Its members
project onto the whole second coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter

namespace Lifting

variable {X Y : Type}

/-- Inverse images of the prescribed ultrafilter together with a regularizing family. -/
def start (π : X → Y) (r : Ultrafilter Y) (j : X → Finset X) :=
  Filter.comap π (r : Filter Y) ⊓ Filter.comap j atTop

variable {π : X → Y} {r : Ultrafilter Y} {j : X → Finset X} {p : Ultrafilter X}

/-- Every extending ultrafilter projects to the prescribed one. -/
theorem projects (h : (p : Filter X) ≤ start π r j) : p.map π = r := by
  apply Ultrafilter.coe_le_coe.mp
  rw [Ultrafilter.coe_map, map_le_iff_le_comap]
  exact h.trans inf_le_left

/-- Every extending ultrafilter has the chosen regularizing family. -/
theorem regularizing (h : (p : Filter X) ≤ start π r j) : Regularizing p := by
  refine ⟨j, fun a ↦ h (mem_inf_of_right ?_)⟩
  exact preimage_mem_comap (m := j) (t := {t | a ∈ t})
    ((eventually_ge_atTop {a}).mono fun _ ht ↦ ht (Finset.mem_singleton_self _))

/-- Every member of the starting filter allows all values of the second coordinate. -/
theorem free {m : X → X} (h : ∀ y z t, ∃ x, π x = y ∧ m x = z ∧ j x = t)
    {U : Set X} (hu : U ∈ start π r j) (z : X) : ∃ x ∈ U, m x = z := by
  obtain ⟨A, ha, B, hb, rfl⟩ := mem_inf_iff.mp hu
  obtain ⟨V, hv, hA⟩ := mem_comap.mp ha
  obtain ⟨W, hw, hB⟩ := mem_comap.mp hb
  obtain ⟨y, hy⟩ := nonempty_of_mem (f := (r : Filter Y)) hv
  obtain ⟨t, ht⟩ := Filter.nonempty_of_mem hw
  obtain ⟨x, hx, hmx, hjx⟩ := h y z t
  exact ⟨x, ⟨hA (show π x ∈ V from hx.symm ▸ hy), hB (show j x ∈ W from hjx.symm ▸ ht)⟩, hmx⟩

end Lifting

end TopologyByExample.WeakPPoints
