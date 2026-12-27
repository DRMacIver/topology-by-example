/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceTransport

/-!
# Reconstruction of a dense integer extension

Given a compact-open base of the remainder, recover the space from
traces on this very base. The homeomorphism respects both labellings.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces

open Set Topology TopologicalSpace MooreTraces

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- An assignment of integer traces to the members of a prescribed base. -/
structure Labels (B : Set (Set X)) where
  /-- The subset of integers placed on each basic set. -/
  trace : B → Set ℕ
  /-- Disjointness and finite covers are respected up to finite errors. -/
  valid : Traces (fun i : B ↦ i.val) trace

variable {B : Set (Set X)}

/-- Trace extension data for the specified base. -/
def Labels.data (A : Labels B) (hb : IsTopologicalBasis B) : Data X :=
  ⟨B, hb, A.trace, A.valid⟩

theorem Presentation.reconstruction [T2Space Y] [LocallyCompactSpace Y]
    (P : Presentation X Y) (hb : IsTopologicalBasis B) (hc : ∀ i : B, IsCompact i.val) :
    ∃ A : Labels B, ∃ e : (A.data hb).Space ≃ₜ Y,
      (∀ x, e (.old x) = P.old x) ∧ ∀ n, e (.added n) = P.added n := by
  choose K hk ho he using fun i : B ↦ P.lift (hc i) (hb.isOpen i.property)
  let A : Labels B := ⟨_, P.valid hk ho he⟩
  let M := A.data hb
  have ha : ∀ i : M.base, P.added ⁻¹' K i = M.trace i := fun _ ↦ rfl
  let e := Equiv.ofBijective _ (P.bijective M)
  exact ⟨A, e.toHomeomorphOfContinuousOpen (P.continuous hk he ha) (P.isOpenMap ho he ha),
    fun _ ↦ rfl, fun _ ↦ rfl⟩

/-- The original labelling of any integer trace extension. -/
def presentation (M : Data X) : Presentation X M.Space where
  old := .old
  added := .added
  embedding := M.embedding
  inj := fun _ _ h ↦ Data.Space.added.inj h
  apart _ _ h := by cases h
  covers y := by
    cases y with
    | old x => exact Or.inl (mem_range_self x)
    | added n => exact Or.inr (mem_range_self n)
  isolated := M.singleton_open
  dense := M.integers_dense

end TopologyByExample.CompactTraces
