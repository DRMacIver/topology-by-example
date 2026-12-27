/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupports
import all TopologyByExample.Spaces.RankedSupports

/-!
# Finite unions of sparse ranked supports

Following the construction of the ideal in §4 of Tsaban,
*A solution of the D-space problem*, arXiv:2609.08039v4, we allow
different ordinal bounds on the finitely many parts of a support.
We work with labelled trees, as in the space of ranked supports.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.RankedSupports

/-- A set of labels and the ordinal below which we test local finiteness. -/
structure Piece where
  /-- Upper bound, excluded. -/
  bound : OmegaOne
  /-- The labels to avoid. -/
  carrier : Set Label

/-- The labels lie below the cut and are sparse at every admitted point below the cut. -/
def Piece.Good (P : Piece) (V : Label → Prop) : Prop :=
  (∀ d ∈ P.carrier, rank d < P.bound) ∧
  ∀ b, rank b < P.bound → V b → SparseAt P.carrier b

/-- Properties of an admission rule sufficient for the countable power theorem. -/
structure Rules (V : Label → Prop) : Prop where
  /-- All children are admitted. -/
  child : ∀ ⦃a⦄, V a → ∀ d ∈ supp a, V d
  /-- Truncation to any set of coordinates is possible at the same rank. -/
  cut : ∀ ⦃a⦄, V a → ∀ M, ∃ b, rank b = rank a ∧ supp b = supp a ∩ M ∧ V b
  /-- Each support has a finite cover by sparse pieces. -/
  pieces : ∀ ⦃a⦄, V a → ∃ H : Set Piece, H.Finite ∧
    (∀ P ∈ H, P.Good V) ∧ ∀ d ∈ supp a, ∃ P ∈ H, d ∈ P.carrier

/-- The original rule uses just one piece. -/
theorem rules : Rules Valid where
  child _ h d hd := ((valid_iff _).mp h |>.1 d hd).2
  cut _ h := truncate h
  pieces a h := by
    let P : Piece := ⟨rank a, supp a⟩
    refine ⟨{P}, finite_singleton _, ?_, fun _ hd ↦ ⟨P, mem_singleton _, hd⟩⟩
    rintro _ (rfl : _ = P)
    exact ⟨fun d hd ↦ ((valid_iff _).mp h |>.1 d hd).1, ((valid_iff _).mp h).2⟩

/-- Admitted characteristic functions for an arbitrary rule. -/
def rows (V : Label → Prop) : Set (Label → Bool) := code '' {a | V a}

end TopologyByExample.RankedSupports

namespace TopologyByExample.RankedIdeal

open RankedSupports

/-- One stage of the finite-union rule. -/
def admissionStep (r : OmegaOne) (prev : ∀ t, t < r → Label → Prop) (a : Label) : Prop :=
  (∀ d ∈ supp a, ∃ h : rank d < r, prev (rank d) h d) ∧
  ∃ H : Set Piece, H.Finite ∧ (∀ P ∈ H, P.bound ≤ r ∧
    (∀ d ∈ P.carrier, rank d < P.bound) ∧
    ∀ b, rank b < P.bound → (∃ h : rank b < r, prev (rank b) h b) → SparseAt P.carrier b) ∧
    ∀ d ∈ supp a, ∃ P ∈ H, d ∈ P.carrier

/-- A label is admitted when the support is built from finitely many sparse pieces. -/
def Valid (a : Label) : Prop := WellFoundedLT.fix admissionStep (rank a) a

/-- Unfold the recursion at the rank of a label. -/
theorem valid_iff (a : Label) : Valid a ↔
    (∀ d ∈ supp a, rank d < rank a ∧ Valid d) ∧
    ∃ H : Set Piece, H.Finite ∧ (∀ P ∈ H, P.bound ≤ rank a ∧ P.Good Valid) ∧
      ∀ d ∈ supp a, ∃ P ∈ H, d ∈ P.carrier := by
  unfold Valid
  rw [WellFoundedLT.fix_eq]
  simp only [admissionStep, Piece.Good, exists_prop]
  refine and_congr_right fun _ ↦ exists_congr fun H ↦ and_congr_right fun _ ↦
    and_congr_left fun _ ↦ forall_congr' fun P ↦ forall_congr' fun _ ↦
      and_congr_right fun h ↦ and_congr_right fun _ ↦ forall_congr' fun b ↦
        forall_congr' fun hb ↦ ?_
  rw [and_iff_right (lt_of_lt_of_le hb h)]

/-- Taking any subset of a support requires no new pieces. -/
theorem truncate {a : Label} (ha : Valid a) (M : Set Label) :
    ∃ b, rank b = rank a ∧ supp b = supp a ∩ M ∧ Valid b := by
  obtain ⟨b, hr, he⟩ := realize (supp a ∩ M) ((countable_supp a).mono inter_subset_left) (rank a)
  obtain ⟨hc, H, hf, hg, hs⟩ := (valid_iff a).mp ha
  refine ⟨b, hr, he, ?_⟩
  rw [valid_iff, hr, he]
  exact ⟨fun _ hd ↦ hc _ hd.1, H, hf, hg, fun _ hd ↦ hs _ hd.1⟩

/-- Combine two supports by taking the union of the two witnessing families. -/
theorem union {a b : Label} (ha : Valid a) (hb : Valid b) :
    ∃ c, supp c = supp a ∪ supp b ∧ Valid c := by
  obtain ⟨c, hr, he⟩ := realize (supp a ∪ supp b) ((countable_supp a).union
    (countable_supp b)) (max (rank a) (rank b))
  obtain ⟨hca, A, hfa, hga, hsa⟩ := (valid_iff a).mp ha
  obtain ⟨hcb, B, hfb, hgb, hsb⟩ := (valid_iff b).mp hb
  refine ⟨c, he, ?_⟩
  rw [valid_iff, hr, he]
  refine ⟨?_, A ∪ B, hfa.union hfb, ?_, ?_⟩
  · rintro d (hd | hd)
    · exact ⟨(hca d hd).1.trans_le (le_max_left _ _), (hca d hd).2⟩
    exact ⟨(hcb d hd).1.trans_le (le_max_right _ _), (hcb d hd).2⟩
  · rintro P (hp | hp)
    · exact ⟨(hga P hp).1.trans (le_max_left _ _), (hga P hp).2⟩
    exact ⟨(hgb P hp).1.trans (le_max_right _ _), (hgb P hp).2⟩
  rintro d (hd | hd)
  · obtain ⟨P, hp, hd⟩ := hsa d hd
    exact ⟨P, Or.inl hp, hd⟩
  obtain ⟨P, hp, hd⟩ := hsb d hd
  exact ⟨P, Or.inr hp, hd⟩

/-- The finite-union version satisfies the hypotheses for Lindelöf powers. -/
theorem rules : Rules Valid where
  child _ h d hd := ((valid_iff _).mp h |>.1 d hd).2
  cut _ h := truncate h
  pieces _ h := by
    obtain ⟨H, hf, hg, hs⟩ := ((valid_iff _).mp h).2
    exact ⟨H, hf, fun _ hp ↦ (hg _ hp).2, hs⟩

/-- One sparse set of earlier admitted labels always suffices. -/
theorem valid_single {a : Label}
    (h : ∀ d ∈ supp a, rank d < rank a ∧ Valid d)
    (hs : ∀ b, rank b < rank a → Valid b → SparseAt (supp a) b) : Valid a := by
  let P : Piece := ⟨rank a, supp a⟩
  refine (valid_iff a).mpr
    ⟨h, {P}, finite_singleton _, ?_, fun _ hd ↦ ⟨P, mem_singleton _, hd⟩⟩
  rintro _ (rfl : _ = P)
  exact ⟨le_rfl, fun d hd ↦ (h d hd).1, hs⟩

/-- The ideal of ranked supports with the topology of pointwise convergence. -/
abbrev Space := ↥(rows Valid)

end TopologyByExample.RankedIdeal
