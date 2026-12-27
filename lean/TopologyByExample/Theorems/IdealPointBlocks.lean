/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ReznichenkoBasic
public import TopologyByExample.Theorems.Disconnectedness
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Isolated points in Reznichenko F-spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample

namespace ReznichenkoSpace

variable {X : Type*} [TopologicalSpace X]

/-- In a Reznichenko F-space every set of isolated points is closed. -/
theorem closed_of_isolated [FSpace X] (h : ReznichenkoSpace X)
    {A : Set X} (hi : ∀ y ∈ A, IsOpen ({y} : Set X)) : IsClosed A := by
  let := h.t1
  refine isClosed_of_closure_subset fun x hx ↦ by_contra fun ha ↦ ?_
  obtain ⟨B, hb, hd, he⟩ := iff_sets.mp h A x hx ha
  let S (r : ℕ) := ⋃ n : ℕ, B (2 * n + r)
  have hc (r : ℕ) : IsCozero (S r) := by
    have hs : (S r).Countable := countable_iUnion fun i ↦ (hb _).1.countable
    simpa using isCozero_sUnion (hs.image (fun y ↦ ({y} : Set X))) (by
      rintro _ ⟨y, hy, rfl⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp hy
      exact clopen_zero (IsClopen.compl ⟨isClosed_singleton, hi y ((hb _).2 hn)⟩))
  have hx' (r : ℕ) : x ∈ closure (S r) := by
    refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
    obtain ⟨n, hn⟩ := eventually_atTop.mp (he U hu hxu)
    obtain ⟨y, hy, hyu⟩ := hn (2 * n + r) (by omega)
    exact ⟨y, hyu, mem_iUnion.mpr ⟨n, hy⟩⟩
  have hs : Disjoint (S 0) (S 1) := by
    refine disjoint_left.mpr fun y hy hz ↦ ?_
    obtain ⟨m, hm⟩ := mem_iUnion.mp hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz
    exact disjoint_left.mp (hd (show 2 * m + 0 ≠ 2 * n + 1 by omega)) hm hn
  obtain ⟨f, hf⟩ := cozero_repr (hc 0)
  obtain ⟨g, hg⟩ := cozero_repr (hc 1)
  have hfg := FSpace.out f g
  rw [hf, hg] at hfg
  exact disjoint_left.mp (hfg hs) (hx' 0) (hx' 1)

/-- Every scattered Reznichenko F-space is discrete. -/
theorem discrete_of_scattered_fSpace [ScatteredSpace X] [FSpace X]
    (h : ReznichenkoSpace X) : DiscreteTopology X := by
  let A := {x : X | IsOpen ({x} : Set X)}
  have hc : IsClosed A := h.closed_of_isolated fun _ hy ↦ hy
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  by_contra hx
  obtain ⟨y, hy, U, hu, ht⟩ := scatteredSpace_iff_exists_isolated.mp
    (inferInstance : ScatteredSpace X) Aᶜ ⟨x, hx⟩
  apply hy
  change IsOpen ({y} : Set X)
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro _ rfl
  exact mem_of_superset (inter_mem hu (hc.isOpen_compl.mem_nhds hy)) ht

end ReznichenkoSpace

end TopologyByExample
