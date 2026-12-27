/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPLabels

/-!
# Ranked labels admitted by countably many sparse pieces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {A : Type}

/-- A cutoff together with labels of smaller rank. -/
abbrev Piece (A : Type) := Height × Set (Label A)

/-- Countably many pieces covering the given set. -/
def Covers (P : Set (Piece A)) (S : Set (Label A)) : Prop :=
  P.Countable ∧ ∀ d ∈ S, ∃ p ∈ P, d ∈ p.2

/-- Admission relative to the earlier ranks. Different pieces may
have different cutoffs, all at most the rank of the root. -/
def pieceStep (r : Height) (prev : ∀ t, t < r → Label A → Prop)
    (a : Label A) : Prop :=
  (∀ d ∈ supp a, ∃ h : rank d < r, prev (rank d) h d) ∧
  ∃ P, Covers P (supp a) ∧ ∀ p ∈ P, ∃ h : p.1 ≤ r,
    (∀ d ∈ p.2, rank d < p.1) ∧
      ∀ b (hb : rank b < p.1), prev (rank b) (hb.trans_le h) b → SparseAt p.2 b

/-- Rank recursion using a countable cover of the child set. -/
def accepts : Height → Label A → Prop := WellFoundedLT.fix pieceStep

/-- The label is admitted at its root rank. -/
def Eligible (a : Label A) : Prop := accepts (rank a) a

/-- A piece has smaller ranks than its cutoff and is sparse at earlier labels. -/
def Good (p : Piece A) : Prop :=
  (∀ d ∈ p.2, rank d < p.1) ∧ ∀ b, rank b < p.1 → Eligible b → SparseAt p.2 b

theorem eligible_iff (a : Label A) : Eligible a ↔
    (∀ d ∈ supp a, rank d < rank a ∧ Eligible d) ∧
    ∃ P, Covers P (supp a) ∧ ∀ p ∈ P, p.1 ≤ rank a ∧ Good p := by
  change WellFoundedLT.fix pieceStep (rank a) a ↔ _
  rw [WellFoundedLT.fix_eq]
  simp only [pieceStep, Good, Eligible, accepts, exists_prop]

/-- Coordinates available in the piecewise construction. -/
def coords (A : Type) := {a : Label A | Eligible a}

/-- All child sets of admitted labels. -/
def supports (A : Type) := supp '' coords A

/-- The P-space of supports with countable piece covers. -/
abbrev Space (A : Type) := Row (supports A)

theorem trim {a : Label A} (ha : Eligible a) (M : Set (Label A)) :
    ∃ b, rank b = rank a ∧ supp b = supp a ∩ M ∧ Eligible b := by
  obtain ⟨b, hr, _, hs⟩ := realize (supp a ∩ M)
    ((mk_le_mk_of_subset inter_subset_left).trans (supp_small a)) (rank a) (tag a)
  refine ⟨b, hr, hs, ?_⟩
  rw [eligible_iff, hr, hs]
  obtain ⟨hd, P, hP, hgood⟩ := (eligible_iff a).mp ha
  exact ⟨fun d h ↦ hd d h.1, P, ⟨hP.1, fun d h ↦ hP.2 d h.1⟩, hgood⟩

end TopologyByExample.RankedSigma
