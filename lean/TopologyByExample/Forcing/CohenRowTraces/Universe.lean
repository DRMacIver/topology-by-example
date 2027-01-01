/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Tree
public import TopologyByExample.Forcing.CohenRowTraces.Statement
public import TopologyByExample.Axioms.CohenRowTraces
import TopologyByExample.Forcing.CohenSymmetry.Entries
import TopologyByExample.Forcing.Principles.Coding

/-!
# Reading the trace principle in the universe of sets

The indices use the von Neumann representation of ω₂. Traces need only
be read on the natural numbers and tests only on pairs of natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace CohenRowTraces

open TransitiveModel

open CohenSymmetry SetTheory.CohenRowTraces Set

/-- The indices below ω₂ and their von Neumann codes. -/
private abbrev idx := UniverseCode.ord aleph2In_univ.{0}

/-- The coding of the rows by members of ω₂. -/
private def e : Coding Index (aleph2In (univ : Set ZFSet.{0})) :=
  ⟨idx.enc, idx.inj, idx.mem, fun _ hx ↦ (idx.mem_iff _).mp hx⟩

/-- The coding of the natural numbers by members of ω. -/
private abbrev nat := UniverseCode.nat

/-- The family of sets of natural numbers coded by the members of L. -/
private def read (L : ZFSet.{0}) : Set (Set ℕ) :=
  nat.preim '' (L : Set ZFSet.{0})

private theorem frequent_iff (A E : ZFSet.{0}) :
    Frequent (aleph2In (univ : Set ZFSet.{0})) A E ↔
      ∀ γ : Index, ∃ i > γ, entries e A ∅ i ⊆ nat.preim E := by
  unfold Frequent
  simp_rw [idx.all_iff, idx.ex_iff, nat.all_iff]
  exact forall_congr' fun _ ↦ exists_congr fun _ ↦
    and_congr UniverseCode.ord_mem_ord Iff.rfl

private theorem tests_iff (A L : ZFSet.{0}) :
    (∀ W ∈ (univ : Set ZFSet.{0}), (∀ E ∈ L, ∀ k ∈ ZFSet.omega,
      ∃ n ∈ ZFSet.omega, n ∈ E ∧ ZFSet.pair k n ∈ W) →
        ∃ i ∈ aleph2In (univ : Set ZFSet.{0}), ∀ k ∈ ZFSet.omega,
          ∃ n ∈ ZFSet.omega, Matrix A i ∅ n ∧ ZFSet.pair k n ∈ W) ↔
    ∀ W : ℕ → Set ℕ, (∀ E ∈ read L, ∀ k, (E ∩ W k).Nonempty) →
      ∃ i, ∀ k, (entries e A ∅ i ∩ W k).Nonempty := by
  refine nat.all_rel_iff nat fun W ↦ ?_
  simp_rw [idx.ex_iff, nat.all_iff, nat.ex_iff, read, forall_mem_image]
  rfl

private theorem rows_iff (A : ZFSet.{0}) :
    (∃ L ∈ (univ : Set ZFSet.{0}), IsCountableIn univ L ∧
      (∀ E ∈ L, Frequent (aleph2In (univ : Set ZFSet.{0})) A E) ∧
        ∀ W ∈ (univ : Set ZFSet.{0}), (∀ E ∈ L, ∀ k ∈ ZFSet.omega,
          ∃ n ∈ ZFSet.omega, n ∈ E ∧ ZFSet.pair k n ∈ W) →
            ∃ i ∈ aleph2In (univ : Set ZFSet.{0}), ∀ k ∈ ZFSet.omega,
              ∃ n ∈ ZFSet.omega, Matrix A i ∅ n ∧ ZFSet.pair k n ∈ W) ↔
    ∃ L : Set (Set ℕ), L.Countable ∧
      (∀ E ∈ L, ∀ γ : Index, ∃ i > γ, entries e A ∅ i ⊆ E) ∧
      ∀ W : ℕ → Set ℕ, (∀ E ∈ L, ∀ k, (E ∩ W k).Nonempty) →
        ∃ i, ∀ k, (entries e A ∅ i ∩ W k).Nonempty := by
  simp_rw [tests_iff, frequent_iff, isCountableIn_univ_iff, card_le_aleph0_iff_countable]
  constructor
  · rintro ⟨L, -, hc, hf, ht⟩
    exact ⟨read L, hc.image _, forall_mem_image.mpr hf, ht⟩
  rintro ⟨L, hc, hf, ht⟩
  let Y := nat.pow.subsetCode L
  have he : read Y = L := by
    ext E
    constructor
    · rintro ⟨y, hy, rfl⟩
      obtain ⟨u, hu, rfl⟩ := nat.pow.mem_subsetCode.mp hy
      exact (nat.preim_subsetCode u).symm ▸ hu
    intro hE
    exact ⟨_, nat.pow.enc_mem.mpr hE, nat.preim_subsetCode E⟩
  refine ⟨Y, mem_univ _, ?_, ?_, he ▸ ht⟩
  · exact (isCountableIn_univ_iff.trans card_le_aleph0_iff_countable).mp
      (nat.pow.countable_iff.mpr hc)
  intro E hE
  exact hf _ (he ▸ mem_image_of_mem nat.preim hE)

/-- Interpretation of the trace sentence in the ambient universe. -/
theorem faithful : TracesIn (univ : Set ZFSet.{0}) ↔ Traces := by
  constructor
  · intro h A
    obtain ⟨X, hx, -⟩ := encode_pair e A A
    exact hx ▸ (rows_iff X).mp (h X (mem_univ _))
  intro h A _
  exact (rows_iff A).mpr (h (entries e A ∅))

end CohenRowTraces

end TopologyByExample.Forcing
