/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPLabels

/-!
# Three families of sets of valid labels

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {A : Type}

/-- Collection of all labels satisfying the rank and sparsity rules. -/
def valids (A : Type) : Set (Label A) := {d | Valid d}

/-- The three restrictions on allowable supports. -/
inductive Mode
  | countable
  | sparse
  | full

/-- Countable sets, supports of valid labels, or sets of size at most continuum. -/
def family (A : Type) : Mode → Set (Set (Label A))
  | .countable => parts (valids A)
  | .sparse => supp '' valids A
  | .full => {S | #S ≤ 𝔠 ∧ S ⊆ valids A}

/-- A P-space of ranked supports. -/
abbrev Space (A : Type) (q : Mode) := Row (family A q)

/-- A point of the middle space given by a valid representative. -/
def point (a : Label A) (ha : Valid a) : Space A .sparse := ⟨supp a, a, ha, rfl⟩

theorem truncate {a : Label A} (hv : Valid a) (M : Set (Label A)) :
    ∃ b, rank b = rank a ∧ supp b = supp a ∩ M ∧ Valid b := by
  obtain ⟨b, hr, _, hs⟩ := realize (supp a ∩ M)
    ((mk_le_mk_of_subset inter_subset_left).trans (supp_small a)) (rank a) (tag a)
  refine ⟨b, hr, hs, ?_⟩
  rw [valid_iff, hr, hs]
  refine ⟨fun d h ↦ ((valid_iff a).mp hv).1 d h.1, fun d h hd ↦ ?_⟩
  obtain ⟨K, hk, hl⟩ := ((valid_iff a).mp hv).2 d h hd
  exact ⟨K, hk, fun c hc ↦ hl c hc.1⟩

theorem assemble [Nonempty A] {S : Set (Label A)}
    (hs : #S ≤ 𝔠) (hv : S ⊆ valids A) (ht : ∀ b, Valid b → SparseAt S b) :
    S ∈ family A .sparse := by
  obtain ⟨r, hr⟩ := bound_height hs (fun i : S ↦ rank i.val)
  obtain ⟨b, he, _, hb⟩ := realize S hs r (Classical.arbitrary A)
  refine ⟨b, ?_, hb⟩
  change Valid b
  rw [valid_iff, he, hb]
  exact ⟨fun d hd ↦ ⟨hr ⟨d, hd⟩, hv hd⟩, fun c _ ↦ ht c⟩

theorem countable_subset [Nonempty A] (q : Mode) :
    family A .countable ⊆ family A q := by
  intro S hs
  cases q with
  | countable => exact hs
  | sparse =>
    exact assemble (countable_le hs.1) hs.2 fun _ _ ↦ ⟨S, hs.1, fun _ h _ ↦ h⟩
  | full => exact ⟨countable_le hs.1, hs.2⟩

theorem subset_full (q : Mode) : family A q ⊆ family A .full := by
  intro S hs
  cases q with
  | countable => exact ⟨countable_le hs.1, hs.2⟩
  | sparse =>
    obtain ⟨a, ha, rfl⟩ := hs
    exact ⟨supp_small a, fun _ h ↦ (((valid_iff _).mp ha).1 _ h).2⟩
  | full => exact hs

end TopologyByExample.RankedP
