/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinPairBasic
public import Mathlib.Topology.Baire.BaireMeasurable
import TopologyByExample.Theorems.Consolidated.OcaTrivial

/-!
# Residual conditions and their sections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinPair

variable {X : Type} [TopologicalSpace X] {n : ℕ}

/-- One residual requirement on an arbitrary finite number of points. -/
abbrev Request (X : Type) [TopologicalSpace X] :=
  Σ n : ℕ, {U : Set (Fin n → X) // U ∈ residual (Fin n → X)}

/-- Section obtained by specifying the first entry. -/
def row (U : Set (Fin (n + 1) → X)) (x : X) : Set (Fin n → X) :=
  (fun t ↦ Fin.cons (α := fun _ ↦ X) x t) ⁻¹' U

/-- A point is admissible when the remaining section is residual. -/
def allowed : Request X → Set X
  | ⟨0, _⟩ => univ
  | ⟨_ + 1, U⟩ => {x | row U.val x ∈ residual _}

theorem allowed_mem [SecondCountableTopology X] (R : Request X) :
    allowed R ∈ residual X := by
  obtain ⟨_ | n, U, hU⟩ := R
  · exact univ_mem
  let e : X × (Fin n → X) ≃ₜ (Fin (n + 1) → X) :=
    { toFun := fun p ↦ Fin.cons (α := fun _ ↦ X) p.1 p.2
      invFun := fun t ↦ (t 0, Fin.tail t)
      left_inv := fun p ↦ by simp
      right_inv := Fin.cons_self_tail
      continuous_toFun := Continuous.finCons (A := fun _ ↦ X) continuous_fst continuous_snd
      continuous_invFun := (continuous_apply _).prodMk
        (Continuous.finTail (A := fun _ ↦ X) continuous_id) }
  have h : e ⁻¹' U ∈ residual _ := by
    change U ∈ Filter.map e (residual _)
    rwa [e.residual_map_eq]
  exact OpenProblems.Solutions.OcaTrivial.residual_sections_of_mem_residual h

/-- The new requirement on the remaining entries. -/
def nextRow (x : X) (R : Request X) (h : x ∈ allowed R) : Request X :=
  match R with
  | ⟨0, U⟩ => ⟨0, U⟩
  | ⟨n + 1, U⟩ => ⟨n, row U.val x, h⟩

/-- A countable collection of requirements. -/
abbrev Requirements (X : Type) [TopologicalSpace X] := {R : Set (Request X) // R.Countable}

/-- Add the sections that must be respected at later stages. -/
def sections (B : Requirements X) (x : X) (h : ∀ R ∈ B.val, x ∈ allowed R) : Set (Request X) :=
  range fun r : B.val ↦ nextRow x r.val (h _ r.property)

theorem countable_sections (B : Requirements X) (x : X) (h : ∀ R ∈ B.val, x ∈ allowed R) :
    (sections B x h).Countable := by
  let := B.property.to_subtype
  exact countable_range _

end TopologyByExample.LuzinPair
