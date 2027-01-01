/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CohenRowTraces.Play
public import Mathlib.Topology.Bases
public import Mathlib.Topology.MetricSpace.Polish

/-!
# A closed cover formulation of the countable trace principle

On any sequence of length ω₂ in a second countable space, one can
fix countably many cofinal sets of indices ahead of time. Every
countable closed cover contains all the terms of one such set in
a single member. The test on Cantor space already gives the original
principle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Filter

namespace TopologyByExample.SetTheory.CohenRowTraces

variable {X : Type*} [TopologicalSpace X]

/-- Every countable closed cover of the range captures a member of
a fixed countable list of cofinal subsequences. -/
def ClosedCovers (x : Index → X) : Prop :=
  ∃ D : ℕ → Set Index, (∀ n γ, ∃ i > γ, i ∈ D n) ∧
    ∀ C : ℕ → Set X, (∀ j, IsClosed (C j)) → (∀ i, ∃ j, x i ∈ C j) →
      ∃ n j, ∀ i ∈ D n, x i ∈ C j

/-- Code the points by the basic open sets they belong to. -/
theorem Traces.closedCovers (h : Traces) [SecondCountableTopology X] (x : Index → X) :
    ClosedCovers x := by
  classical
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis X
  let := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat B
  let A (i : Index) := e '' {b : B | x i ∈ b.val}
  obtain ⟨L, hL, hcof, htest⟩ := h A
  have hl : L.Nonempty := by
    by_contra hn
    obtain ⟨i, hi⟩ := htest (fun _ ↦ ∅) (fun E hE ↦ (hn ⟨E, hE⟩).elim)
    obtain ⟨_, -, hm⟩ := hi 0
    exact hm
  obtain ⟨E, rfl⟩ := hL.exists_eq_range hl
  refine ⟨fun n ↦ {i | A i ⊆ E n}, fun n ↦ hcof _ (mem_range_self n), ?_⟩
  intro C hC hx
  by_contra! hn
  let W (j : ℕ) := e '' {b : B | b.val ⊆ (C j)ᶜ}
  obtain ⟨i, hi⟩ := htest W (by
    rintro _ ⟨n, rfl⟩ j
    obtain ⟨i, hi, hbad⟩ := hn n j
    obtain ⟨U, hu, hm, hsub⟩ := hb.exists_subset_of_mem_open (a := x i) hbad (hC j).isOpen_compl
    exact ⟨e ⟨U, hu⟩, hi ⟨⟨U, hu⟩, hm, rfl⟩, ⟨⟨U, hu⟩, hsub, rfl⟩⟩)
  obtain ⟨j, hj⟩ := hx i
  obtain ⟨_, ⟨b, hm, rfl⟩, c, hs, heq⟩ := hi j
  obtain rfl := he heq
  exact hs hm hj

/-- The test on the Cantor space is sufficient. -/
theorem traces_iff_cantor :
    Traces ↔ ∀ x : Index → ℕ → Bool, ClosedCovers x := by
  classical
  refine ⟨fun h ↦ h.closedCovers, fun h A ↦ ?_⟩
  let x (i : Index) (m : ℕ) : Bool := decide (m ∈ A i)
  obtain ⟨D, hd, hcov⟩ := h x
  let E (n : ℕ) := ⋃ i ∈ D n, A i
  refine ⟨range E, countable_range _, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩ γ
    obtain ⟨i, hi, hm⟩ := hd n γ
    exact ⟨i, hi, fun m hmi ↦ mem_iUnion₂.mpr ⟨i, hm, hmi⟩⟩
  intro W hw
  by_contra! hn
  let C (j : ℕ) := {y : ℕ → Bool | ∀ m ∈ W j, y m = false}
  have hc (j : ℕ) : IsClosed (C j) := by
    simp only [C, ofPred_forall]
    exact isClosed_iInter fun m ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply _) continuous_const
  obtain ⟨n, j, hh⟩ := hcov C hc (fun i ↦ by
    obtain ⟨j, hj⟩ := hn i
    refine ⟨j, fun m hm ↦ ?_⟩
    exact decide_eq_false fun h ↦ (show (A i ∩ W j).Nonempty from ⟨m, h, hm⟩).ne_empty hj)
  obtain ⟨m, hm, hw'⟩ := hw _ (mem_range_self n) j
  obtain ⟨i, hi, hmi⟩ := mem_iUnion₂.mp hm
  have hx := hh i hi m hw'
  simp [x, hmi] at hx

end TopologyByExample.SetTheory.CohenRowTraces
