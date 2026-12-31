/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceApex.Ambient
public import TopologyByExample.Theorems.SequenceApex.Choice
public import TopologyByExample.Spaces.SequenceApex.Coding
import TopologyByExample.Theorems.SigmaCompactSubmetrizable
import TopologyByExample.Theorems.SparseTwin022
import Mathlib.Analysis.Real.Cardinality

/-!
# Selecting a graph with constraints on separation and on self-maps

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Cardinal

/-- The three kinds of requirements are indexed by pairs of open sets,
sequences of open sets with a repetition parameter, and countable graphs. -/
abbrev Request := ({U : Set Ambient // IsOpen U} × {V : Set Ambient // IsOpen V}) ⊕
  (((ℕ → {U : Set Strip // IsOpen U}) × ℝ) ⊕ (ℕ → Ambient × Ambient))

/-- If an entry can approach from two prescribed sides, keep a sequence
on each. The second kind of requirement puts many points in a Gδ. The
last puts a point into the graph while reserving the label of a predicted
image different from it. -/
def options : Request → Set (Entry × Label)
  | .inl (U, V) => {a | ∀ n, a.1.seq true n ∈ U.val ∧ a.1.seq false n ∈ V.val}
  | .inr (.inl (G, _)) => {a | ∀ n, a.1.point ∈ (G n).val}
  | .inr (.inr d) => {a | ∃ b : Strip, b.1 = a.2 ∧ b ≠ a.1.point ∧
      Predicts d a.1.seq (e b)}

/-- Only requests that can be satisfied outside any small set of
labels will be needed. -/
abbrev Index := {r : Request // Large Entry.label (options r)}

private theorem opens_small {Z : Type} [TopologicalSpace Z] [SecondCountableTopology Z] :
    #{U : Set Z // IsOpen U} ≤ 𝔠 := by
  have : CountableNetwork Z := by
    obtain ⟨N, hN, _, hn⟩ := exists_countable_basis Z
    exact ⟨⟨N, hN, fun _ _ ho hx ↦ hn.exists_subset_of_mem_open hx ho⟩⟩
  exact CountableNetwork.mk_isOpen_le_continuum

theorem index_small : #Index ≤ 𝔠 := by
  have := second_countable
  have ha : #Ambient ≤ 𝔠 := cardinal_mk_le_continuum_of_secondCountable_t0
  have pow {a : Cardinal} (h : a ≤ 𝔠) : a ^ ℵ₀ ≤ 𝔠 :=
    (power_le_power_right h).trans_eq continuum_power_aleph0
  refine (mk_subtype_le _).trans ?_
  unfold Request
  simp only [mk_sum, mk_prod, mk_arrow, lift_uzero, mk_nat, mk_real]
  refine add_le_of_le aleph0_le_continuum (mul_le_of_le aleph0_le_continuum
    opens_small opens_small) (add_le_of_le aleph0_le_continuum ?_ ?_)
  · exact mul_le_of_le aleph0_le_continuum (pow opens_small) le_rfl
  exact pow (mul_le_of_le aleph0_le_continuum ha ha)

theorem exists_selection :
    ∃ g : Index → Entry × Label, (∀ i, g i ∈ options i.val) ∧
      Injective (fun i ↦ (g i).1.label) ∧ ∀ i j, (g i).1.label = (g j).2 → i = j :=
  distinct (p := Entry.label) index_small (R := fun i : Index ↦ options i.val)
    fun i ↦ i.property

/-- One choice of a point and a reserved label at each stage. -/
def selection : Index → Entry × Label := exists_selection.choose

theorem satisfies (i : Index) : selection i ∈ options i.val :=
  exists_selection.choose_spec.1 i

/-- The chosen entry at a stage. -/
def entry (i : Index) : Entry := (selection i).1

/-- The label of the point chosen at a stage. -/
def label (i : Index) : Label := (entry i).label

theorem unique_label : Injective label := exists_selection.choose_spec.2.1

theorem reserved {i j : Index} (he : label i = (selection j).2) : i = j :=
  exists_selection.choose_spec.2.2 i j he

end TopologyByExample.SequenceApex
