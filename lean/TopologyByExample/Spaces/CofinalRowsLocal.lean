/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofinalRows
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Spaces.CofinalRows

/-!
# Countable character and compact sets in the cofinal row topology

A tail of rows together with a single point gives the typical
neighbourhood, but no compact set can contain even one row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofinalRows

/-- The cofinal row space is nodec. -/
theorem nodec : NodecSpace Point := by
  intro A ha
  have hn : (closure A)ᶜ ≠ ∅ := by
    intro he
    have heq : closure A = univ := by simpa using congrArg (·ᶜ) he
    rw [IsNowhereDense, heq, interior_univ] at ha
    exact univ_nonempty.ne_empty ha
  obtain ⟨n, h⟩ := Or.resolve_left
    (show IsOpen (closure A)ᶜ from isClosed_closure.isOpen_compl) hn
  exact isOpen_compl_iff.mp (.inr ⟨n, fun x hx ha ↦ h x hx (subset_closure ha)⟩)

/-- Tails of rows with the given point form a countable local base. -/
theorem firstCountable : FirstCountableTopology Point := by
  constructor
  intro x
  let U (n : ℕ) := insert x {y : Point | n ≤ y.row}
  have hb : (𝓝 x).HasBasis (fun _ ↦ True) U := by
    constructor
    intro V
    constructor
    · intro h
      obtain ⟨W, hs, ho, hx⟩ := mem_nhds_iff.mp h
      obtain ⟨n, hn⟩ := Or.resolve_left ho (show W.Nonempty from ⟨x, hx⟩).ne_empty
      exact ⟨n, trivial, (insert_subset hx (fun y hy ↦ hn y hy)).trans hs⟩
    rintro ⟨n, -, hn⟩
    have ho : IsOpen (U n) := .inr ⟨n, fun _ h ↦ .inr h⟩
    exact mem_of_superset (ho.mem_nhds (mem_insert _ _)) hn
  exact hb.isCountablyGenerated

/-- Compact sets in the cofinal row space have empty interior. -/
theorem nowhereLocallyCompact : NowhereLocallyCompactSpace Point := by
  constructor
  intro K hk
  by_contra hn
  obtain ⟨n, h⟩ := Or.resolve_left (show IsOpen (interior K) from isOpen_interior) hn
  obtain ⟨x, he, hx⟩ := outside_compact hk n
  exact hx (interior_subset (h x he.ge))

end TopologyByExample.CofinalRows
