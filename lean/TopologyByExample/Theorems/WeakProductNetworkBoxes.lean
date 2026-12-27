/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductBasic
public import Mathlib.Data.Set.Countable

/-!
# Countably many network sets on each finite face

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} {b : ∀ i, X i}
variable (b) (S : Set I) (N : ∀ i, Set (Set (X i)))

/-- A box restricted to the face by prescribing base values outside. -/
def piece (v : (i : S) → ↥(insert univ (N i.val))) : Set (Space b) :=
  {x | supp x ⊆ S ∧ ∀ i : S, x.val i ∈ (v i).val}

/-- Network sets available from this finite set of coordinates. -/
def pieces : Set (Set (Space b)) := range (piece b S N)

theorem pieces_countable (hs : S.Finite) (hn : ∀ i, (N i).Countable) :
    (pieces b S N).Countable := by
  let := hs.to_subtype
  let (i : S) : Countable ↥(insert univ (N i.val)) :=
    ((hn i.val).insert _).to_subtype
  exact countable_range _

variable {b S N}

theorem pieces_refine {x : Space b} {F : Set I} {V : ∀ i, Set (X i)}
    (hs : supp x ⊆ S) (hv : ∀ i, x.val i ∈ V i)
    (hn : ∀ i ∈ S, i ∈ F → ∃ P ∈ N i, x.val i ∈ P ∧ P ⊆ V i) :
    ∃ W ∈ pieces b S N, x ∈ W ∧ ∀ z ∈ W, ∀ i ∈ F, z.val i ∈ V i := by
  classical
  have h (i : S) : ∃ P : ↥(insert univ (N i.val)),
      x.val i ∈ P.val ∧ (i.val ∈ F → P.val ⊆ V i) := by
    by_cases hi : i.val ∈ F
    · obtain ⟨P, hp, hx, ht⟩ := hn i.val i.property hi
      exact ⟨⟨P, Or.inr hp⟩, hx, fun _ ↦ ht⟩
    exact ⟨⟨univ, Or.inl rfl⟩, mem_univ _, fun hf ↦ (hi hf).elim⟩
  choose v hm hv' using h
  refine ⟨_, mem_range_self v, ⟨hs, hm⟩, ?_⟩
  intro z hz i hi
  by_cases he : i ∈ S
  · exact hv' ⟨i, he⟩ hi (hz.2 _)
  have h₁ : x.val i = b i := not_not.mp fun h ↦ he (hs h)
  have h₂ : z.val i = b i := not_not.mp fun h ↦ he (hz.1 h)
  rw [h₂, ← h₁]
  exact hv i

end TopologyByExample.WeakProduct
