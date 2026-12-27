/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Envelope
public import TopologyByExample.Forcing.Capture.Signs.Small.ArithmeticMove
public import TopologyByExample.Forcing.Capture.Signs.Small.Pieces
public import TopologyByExample.Forcing.Capture.Signs.Small.Reindex
public import TopologyByExample.Forcing.Capture.Signs.Small.Request

/-!
# Finite tests of signs in a common vocabulary

Several lists of variables and several fields, each field given on
its own basis, can be combined on a common basis. All access to the
input lists is through tests in the original algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Germ in
/-- A simultaneous request, before specifying signs and thresholds. -/
structure Motive (S B W : ZFSet.{u}) (n p : ℕ) where
  /-- The earlier conditions to retain. -/
  prior : ZFSet.{u} → ZFSet.{u} → Prop
  /-- One test reads all earlier conditions. -/
  test : Binary S B prior
  /-- The letter must belong to the alphabet. -/
  nat : ∀ ⦃t l⦄, prior t l → l ∈ ZFSet.omega
  /-- The lists of moving variables. -/
  names : Fin n → ZFSet.{u}
  /-- These lists are measurable. -/
  lists : ∀ i, Germ.Array S B (names i)
  /-- The bases of the fields. -/
  bases : Fin p → ZFSet.{u}
  /-- The bases are measurable and belong to the given pool. -/
  valid : ∀ j, Basis S B W (bases j)
  /-- The coefficients of the fields. -/
  tables : Fin p → ZFSet.{u}
  /-- The coefficient codes are measurable. -/
  written : ∀ j, tables j ∈ B

namespace Motive

open Language Germ Walsh Program

variable {W v t Z : ZFSet.{u}} {n p : ℕ} {P J : Size.{u}} {K : Columns.{u}}

variable (A : Motive S B W n p)

/-- All named variables at this parameter belong to the given pool. -/
def Allowed (t : ZFSet.{u}) :=
  ∀ i l, l ∈ ZFSet.omega → atLetter (A.names i) t l ∈ W

/-- The field attached to the letter. -/
def field (t l : ZFSet.{u}) (j : Fin p) :=
  series (A.tables j) (ZFSet.pair t l)

/-- Positions of variable names in the common list. -/
def indexes (v t l : ZFSet.{u}) (i : Fin n) :=
  slot v t (atLetter (A.names i) t l)

/-- The fields on the common list. -/
def fields (v t l : ZFSet.{u}) (j : Fin p) :=
  carry (move v t (A.bases j) t) (A.field t l j)

/-- All input variables appear on the common list. -/
structure Includes (v t : ZFSet.{u}) : Prop where
  /-- Each variable name can be looked up. -/
  names : ∀ l ∈ ZFSet.omega, ∀ i,
    seq v t (A.indexes v t l i) = atLetter (A.names i) t l
  /-- Every input basis can be reindexed. -/
  bases : ∀ j, Set.range (seq (A.bases j) t) ⊆ Set.range (seq v t)

theorem common (D : Frame V S X B) (hs : Stored V S B) (hw : W ∈ B)
    (hω : ZFSet.omega ⊆ W) :
    ∃ v, Basis S B W v ∧ ∀ t ∈ S, A.Allowed t → A.Includes v t := by
  have h := (Set.finite_range A.names).union (Set.finite_range A.bases)
  obtain ⟨v, hv, he⟩ := common_basis D hs hw hω h (by
    rintro _ (⟨i, rfl⟩ | ⟨j, rfl⟩)
    · exact A.lists i
    exact (A.valid j).toArray)
  refine ⟨_, hv, fun t ht ha ↦ ⟨?_, ?_⟩⟩
  · intro l hl i
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hl
    exact seq_slot (he t ht _ (.inl ⟨i, rfl⟩) t ht le_rfl k (ha i _ hl))
  rintro j _ ⟨k, rfl⟩
  exact he t ht _ (.inr ⟨j, rfl⟩) t ht le_rfl k ((A.valid j).pool ht k)

variable {m : Language.{u}}

theorem labels (A : Motive m.space m.tests W n p) (hv : Basis m.space m.tests W v) :
    m.Labels (A.indexes v) :=
  Fn.pieces (g := fun t i ↦ A.indexes v t (zfNat i)) fun i ↦
    slots hv (A.lists i) (q := id) (.var 0)

theorem coefficients [Numerical m]
    (A : Motive m.space m.tests W n p) (hv : Basis m.space m.tests W v) :
    m.Fields (A.fields v) := by
  apply Expansion.pieces (g := fun t i ↦ A.fields v t (zfNat i))
  intro j
  exact Expansion.carry (read_series (α := ℕ) (A.written j))
    (moves hv (A.valid j).toArray (q := id) (.var 0))

/-- Interpreting a moved variable gives the original sign. -/
theorem Includes.sign {A : Motive S B W n p} (h : A.Includes v t) (Z : ZFSet.{u})
    (l) (hl : l ∈ ZFSet.omega) (i : Fin n) :
    signs Z v t (A.indexes v t l i) = true ↔ atLetter (A.names i) t l ∈ Z := by
  rw [signs_true, h.names l hl]

/-- Reindexing preserves evaluation. -/
theorem Includes.value {A : Motive S B W n p} (h : A.Includes v t) (ht : t ∈ S)
    (Z l : ZFSet.{u}) (j : Fin p) :
    Walsh.value (A.fields v t l j) (signs Z v t) =
      Walsh.value (A.field t l j) (signs Z (A.bases j) t) := by
  rw [fields, value_carry, signs_move (A.valid j) ht (h.bases j)]

end Motive

end TopologyByExample.Forcing.CaptureSmall
