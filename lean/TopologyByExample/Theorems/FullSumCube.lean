/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteSumMarker
public import Mathlib.Data.Set.Card
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Option

/-!
# Full cubes from singleton changes

Encode the failure of a conjunctive property and the presence of a disjunctive
property by membership in a set. The extra coordinate records the fixed point
property for homeomorphisms. One neutral marker and one compatible space for
each singleton suffice to realise the entire power set of the enlarged index.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.IndependentProjection.SumCoordinates

variable {ι : Type*} (p : SumCoordinates ι)

/-- Profiles on the sum coordinates together with one extra coordinate for HFPP. -/
@[expose] def markedProfiles : Set (Set (Option ι)) :=
  {s | ∃ (X : Type) (_ : TopologicalSpace X),
    (HomeomorphismFixedPointProperty X ↔ none ∈ s) ∧ ∀ i, p.changed X i ↔ some i ∈ s}

/-- The neutral marker and the single-coordinate changes needed for a full cube. -/
@[expose] def HasBasis : Prop :=
  ∃ (M : Type) (_ : TopologicalSpace M), Nontrivial M ∧ ConnectedSpace M ∧
    HomeomorphismFixedPointProperty M ∧ p.admissible M ∧ (∀ i, ¬p.changed M i) ∧
      ∀ i : ι, ∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ p.admissible X ∧
        (ConnectedSpace X ∨ TotallyDisconnectedSpace X ∨ MarkerAvoids M X) ∧
          ∀ j, p.changed X j ↔ j = i

/-- The same suppliers serve for every assignment, including the two constant ones. -/
theorem markedProfiles_eq_univ [Finite ι] (h : p.HasBasis) : p.markedProfiles = Set.univ := by
  classical
  let := Fintype.ofFinite ι
  obtain ⟨M, tm, nt, conn, fixed, adm, neutral, supply⟩ := h
  refine Set.eq_univ_of_forall fun s ↦ ?_
  let t := Finset.univ.filter fun i : ι ↦ some i ∈ s
  have ht (i : ι) : i ∈ t ↔ some i ∈ s := by simp [t]
  have hM : p.Fits t M := fun i hi ↦ (neutral i hi).elim
  have change (i : ι) (hi : i ∈ t) :
      ∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ p.admissible X ∧
        (ConnectedSpace X ∨ TotallyDisconnectedSpace X ∨ MarkerAvoids M X) ∧
          p.Fits t X ∧ p.changed X i := by
    obtain ⟨X, tx, nx, ax, avoid, bits⟩ := supply i
    exact ⟨X, tx, nx, ax, avoid, fun j hj ↦ (bits j).mp hj ▸ hi, (bits i).mpr rfl⟩
  by_cases hs : none ∈ s
  · obtain ⟨X, tx, hf, bits⟩ := p.realise_with_hfpp t adm hM (fun i hi _ ↦ change i hi)
    exact ⟨X, tx, iff_of_true hf hs, fun i ↦ (bits i).trans (ht i)⟩
  · obtain ⟨X, tx, hf, bits⟩ := p.realise_without_hfpp t adm hM (by
      intro i hi
      obtain ⟨Y, ty, ny, ay, _, hy⟩ := change i hi
      exact ⟨Y, ty, ny, ay, hy⟩)
    exact ⟨X, tx, iff_of_false hf hs, fun i ↦ (bits i).trans (ht i)⟩

/-- A basis on `n` sum coordinates gives all `2 ^ (n + 1)` marked profiles. -/
theorem ncard_markedProfiles [Fintype ι] (h : p.HasBasis) :
    p.markedProfiles.ncard = 2 ^ (Fintype.card ι + 1) := by
  classical
  rw [p.markedProfiles_eq_univ h, Set.ncard_univ, Nat.card_eq_fintype_card,
    Fintype.card_set, Fintype.card_option]

end TopologyByExample.IndependentProjection.SumCoordinates
