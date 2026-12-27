/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaSize
public import TopologyByExample.Spaces.RankedPSize

/-!
# Four support rules with the same size of coordinate set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

/-- Add countably many sparse pieces as a fourth rule. -/
inductive Rule
  | basic (q : Mode)
  | pieces

/-- The set of available coordinates for a rule. -/
def labels (A : Type) : Rule → Set (Label A)
  | .basic _ => valids A
  | .pieces => coords A

/-- The allowable supports. -/
def sets (A : Type) : Rule → Set (Set (Label A))
  | .basic q => family A q
  | .pieces => supports A

/-- The common countable-test topology for all four rules. -/
abbrev Model (A : Type) (q : Rule) := Row (sets A q)

variable {A : Type} {q : Rule}

theorem bound {S : Set (Label A)} (hs : S ∈ sets A q) :
    #S ≤ 𝔠 ∧ S ⊆ labels A q := by
  cases q with
  | basic m => exact subset_full m hs
  | pieces => exact ⟨(cover_of_mem hs).1, (cover_of_mem hs).2.1⟩

theorem hereditary {S : Set (Label A)} (hs : S ∈ sets A q) (M : Set (Label A)) :
    S ∩ M ∈ sets A q := by
  cases q with
  | basic m => exact truncate_mem m S hs M
  | pieces => exact restrict_mem hs inter_subset_left

variable [Nonempty A]

theorem contains_countable (q : Rule) : parts (labels A q) ⊆ sets A q := by
  cases q with
  | basic m => exact countable_subset m
  | pieces => exact all_countable

/-- Regard a countable set of available labels as a point. -/
def smallPoint (A : Type) [Nonempty A] (q : Rule) (S : parts (labels A q)) : Model A q :=
  ⟨S.val, contains_countable q S.property⟩

theorem inhabited (A : Type) [Nonempty A] (q : Rule) : Nonempty (Model A q) :=
  ⟨smallPoint A q ⟨∅, countable_empty, empty_subset _⟩⟩

theorem labels_size (A : Type) [Nonempty A] (q : Rule) : #(labels A q) = size A := by
  cases q with
  | basic m => exact valids_card A
  | pieces => exact coords_card A

theorem pattern_set (A : Type) [Nonempty A] (q : Rule) :
    ∃ K ∈ parts (labels A q), #K = ℵ₀ := by
  cases q with
  | basic m => exact independent A
  | pieces => exact leaves A

end TopologyByExample.RankedSigma
