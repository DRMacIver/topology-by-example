/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupMesh

/-!
# Disjoint open layers in a topological group

A fixed sequence of symmetric neighbourhoods gives countably many
disjoint open layers. Each point belongs to a cell with a uniform
margin for right multiplication, determined by the layer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

namespace Cover

variable (P : Region G)

/-- Prefix products of the successively smaller neighbourhoods, starting at index 1. -/
def reach : ℕ → Set G
  | 0 => {1}
  | n + 1 => {x | ∃ y ∈ reach n, ∃ z ∈ (step P (n + 1)).val, y * z = x}

private theorem advance (n : ℕ) {x y : G}
    (hx : x ∈ reach P n) (hy : y ∈ (step P (n + 1)).val) :
    x * y ∈ reach P (n + 1) :=
  ⟨_, hx, _, hy, rfl⟩

private theorem bound (n : ℕ) {x y : G}
    (hx : x ∈ reach P n) (hy : y ∈ (step P n).val) :
    x * y ∈ (step P 0).val := by
  induction n generalizing x y with
  | zero =>
    obtain rfl : x = 1 := hx
    rwa [one_mul]
  | succ n ih =>
    obtain ⟨a, ha, b, hb, rfl⟩ := hx
    rw [mul_assoc]
    exact ih ha (step_mul P n hb hy)

/-- The points strictly inside the part first reached from g at depth n+1. -/
def cell (n : ℕ) (g : G) : Set G :=
  interior {x | g⁻¹ * x ∈ reach P (n + 1) ∧
    ∀ h, WellOrderingRel h g → h⁻¹ * x ∉ reach P (n + 1)}

theorem cell_open (n : ℕ) (g : G) : IsOpen (cell P n g) := isOpen_interior

theorem cell_subset (n : ℕ) (g : G) : cell P n g ⊆ left g P.val := by
  intro x hx
  have he : g⁻¹ * x ∈ reach P (n + 1) := (interior_subset hx).1
  apply step_sub_zero P
  simpa only [mul_one] using bound P (n + 1) he (step_one _ _)

theorem unique (n : ℕ) (x : G) : {g | x ∈ cell P n g}.Subsingleton := by
  intro g hg h hh
  have h1 := interior_subset (show x ∈ cell P n g from hg)
  have h2 := interior_subset (show x ∈ cell P n h from hh)
  rcases trichotomous_of WellOrderingRel g h with hlt | he | hgt
  · exact (h2.2 g hlt h1.1).elim
  · exact he
  · exact (h1.2 h hgt h2.1).elim

theorem margin (x : G) :
    ∃ (n : ℕ) (g : G), ∀ y ∈ (step P (n + 2)).val, x * y ∈ cell P n g := by
  let S := {g : G | ∃ n, g⁻¹ * x ∈ reach P n}
  have hn : S.Nonempty := ⟨x, 0, show x⁻¹ * x ∈ ({1} : Set G) by simp⟩
  obtain ⟨g, ⟨n, hx⟩, hmin⟩ := WellOrderingRel.isWellOrder.wf.has_min S hn
  have hs : left x (step P (n + 2)).val ⊆ cell P n g := by
    apply (left_open x (step_open P (n + 2))).subset_interior_iff.mpr
    intro z hz
    have hz' : x⁻¹ * z ∈ (step P (n + 2)).val := hz
    constructor
    · simpa [mul_assoc] using advance P n hx (step_sub P (n + 1) hz')
    intro h hlt hh
    apply hmin h _ hlt
    refine ⟨n + 2, ?_⟩
    simpa [mul_assoc] using advance P (n + 1) hh (step_inv P (n + 2) hz')
  refine ⟨n, g, fun y hy ↦ hs ?_⟩
  change x⁻¹ * (x * y) ∈ (step P (n + 2)).val
  rwa [inv_mul_cancel_left]

end Cover

end TopologyByExample.SigmaGroup
