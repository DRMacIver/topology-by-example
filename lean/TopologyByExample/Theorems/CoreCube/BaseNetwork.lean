/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Bounds
public import TopologyByExample.Theorems.NetworkExtensions

/-!
# A countable k-network for the rows and the base

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- The portion of the rows included above a member of a network on the base. -/
def part (W : Set A.B) (s : Set A.D × ℕ) : Set (Space A S T) :=
  {x | foot x ∈ W ∧ match x with
    | base _ => True
    | row r _ => r.1 ∈ s.1 ∧ r.1 ∈ A.active ∧ s.2 ≤ r.2
    | left _ | right _ => False}

/-- All row points form one countable set. -/
def rows (A : Design) (S T : Type) : Set (Space A S T) :=
  {x | ∃ r i, x = row r i}

theorem countable_rows (A : Design) (S T : Type) : (rows A S T).Countable := by
  apply (countable_range (fun ri : A.Index × Option ℕ ↦ (row ri.1 ri.2 : Space A S T))).mono
  rintro _ ⟨r, i, rfl⟩
  exact ⟨(r, i), rfl⟩

omit [TopologicalSpace S] [TopologicalSpace T] in
theorem part_subset {U : Set (Space A S T)} {W : Set A.B} {E : Set A.D} {n : ℕ}
    (h : W ⊆ safe U E n) : part W (E, n) ⊆ U := by
  rintro (b | ⟨⟨d, j⟩, i⟩ | s | t) hx
  · exact (h hx.1).1
  · exact (h hx.1).2 d hx.2.1 rfl hx.2.2.1 j hx.2.2.2 i
  · exact (show False from hx.2).elim
  · exact (show False from hx.2).elim

/-- A single countable family covers the entire part off the attachments
inside arbitrary open neighbourhoods of compact sets. -/
theorem base_network [SecondCountableTopology A.B] :
    ∃ N : Set (Set (Space A S T)), N.Countable ∧
      ∀ K : Set (Space A S T), IsCompact K → ∀ U, IsOpen U → K ⊆ U →
        ∃ V ∈ N, V ⊆ U ∧ (∀ b, base b ∈ K → base b ∈ V) ∧
          ∀ r i, row r i ∈ K → row r i ∈ V := by
  have : CountableKNetwork A.B := CountableKNetwork.of_secondCountable
  obtain ⟨B, hc, hn⟩ := CountableKNetwork.pseudobase (X := A.B)
  have he : {E : Set A.D | E.Finite ∨ E = univ}.Countable :=
    Set.Countable.ofPred_finite.union (countable_singleton univ)
  have hp := hc.image2 (he.prod (countable_univ (α := ℕ))) (part (A := A) (S := S) (T := T))
  have hr := countable_ofPred_finite_subset (countable_rows A S T)
  refine ⟨_, hp.image2 hr (· ∪ ·), fun K hk U hu hs ↦ ?_⟩
  obtain ⟨E, n, hE, hocc, hn'⟩ := safe_bound hk hu hs
  obtain ⟨W, hw, hkw, hw'⟩ := hn _ (hk.image continuous_foot) _ isOpen_interior hn'
  obtain ⟨F, hf, hfk, hf', hex⟩ := finite_exceptions hk n
  refine ⟨_, ⟨_, ⟨W, hw, (E, n), ⟨hE, trivial⟩, rfl⟩, F, ⟨hf, hf'⟩, rfl⟩,
    union_subset (part_subset (hw'.trans interior_subset)) (hfk.trans hs),
    fun b hb ↦ .inl ⟨hkw (mem_image_of_mem _ hb), trivial⟩, ?_⟩
  rintro ⟨d, j⟩ i hi
  rcases hex _ _ hi with h | h
  · exact .inl ⟨hkw (mem_image_of_mem _ hi), hocc ⟨j, i, hi⟩, h⟩
  · exact .inr h

end Space

end TopologyByExample.CoreCube
