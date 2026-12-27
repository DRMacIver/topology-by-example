/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Constructions
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Concentration and a Gδ diagonal

The finite coincidence diagonals are Gδ when the ordinary one is.
An off-diagonal set concentrated on such a diagonal must be countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Cardinal

/-- The n-diagonal consists of tuples with a repeated coordinate. -/
def coincidence (X : Type) (n : ℕ) : Set (Fin n → X) :=
  {x | ∃ i j : Fin n, i ≠ j ∧ x i = x j}

/-- Every open set containing B contains all but countably many points of A. -/
def Concentrated {X : Type} [TopologicalSpace X] (A B : Set X) : Prop :=
  ∀ U : Set X, IsOpen U → B ⊆ U → (A \ U).Countable

variable {X : Type} [TopologicalSpace X]

theorem countable_of_concentrated {A B : Set X} (hg : IsGδ B) (hd : Disjoint A B)
    (hc : Concentrated A B) : A.Countable := by
  obtain ⟨U, ho, he⟩ := hg.eq_iInter_nat
  have h (i : ℕ) : (A \ U i).Countable := hc _ (ho i) (he.subset.trans (iInter_subset U i))
  refine (countable_iUnion h).mono fun x hx ↦ by_contra fun hn ↦ ?_
  refine disjoint_left.mp hd hx (he.symm ▸ mem_iInter.mpr fun i ↦ ?_)
  exact by_contra fun hxi ↦ hn (mem_iUnion.mpr ⟨i, hx, hxi⟩)

theorem coincidence_gdelta (hd : IsGδ (diagonal X)) (n : ℕ) :
    IsGδ (coincidence X n) := by
  let D := {p : Fin n × Fin n | p.1 ≠ p.2}
  let V (p : Fin n × Fin n) := (fun x : Fin n → X ↦ (x p.1, x p.2)) ⁻¹' diagonal X
  have he : coincidence X n = ⋃ p ∈ D, V p := by
    ext x
    rw [mem_iUnion₂]
    exact ⟨fun ⟨i, j, hij, he⟩ ↦ ⟨(i, j), hij, he⟩,
      fun ⟨p, hp, he⟩ ↦ ⟨p.1, p.2, hp, he⟩⟩
  rw [he]
  exact IsGδ.biUnion (toFinite _) fun p _ ↦
    IsGδ.preimage ((continuous_apply p.1).prodMk (continuous_apply p.2)) hd

theorem countable_coincidence (hd : IsGδ (diagonal X)) {n : ℕ} {A : Set (Fin n → X)}
    (ha : Disjoint A (coincidence X n)) (hc : Concentrated A (coincidence X n)) :
    A.Countable :=
  countable_of_concentrated (coincidence_gdelta hd n) ha hc

theorem no_concentration [Uncountable X] (hd : IsGδ (diagonal X)) :
    ¬ ∃ (k : ℕ → ℕ) (A : ∀ m, Set (Fin (k m + 2) → X)), (⨆ m, #(A m)) = #X ∧
      ∀ m, Disjoint (A m) (coincidence X (k m + 2)) ∧
        Concentrated (A m) (coincidence X (k m + 2)) := by
  rintro ⟨k, A, h, hh⟩
  exact aleph0_lt_mk.not_ge (h.symm.trans_le (ciSup_le' fun m ↦
    (countable_coincidence hd (hh m).1 (hh m).2).le_aleph0))

end TopologyByExample.PrueferFunction
