/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.ArithmeticMove
public import TopologyByExample.Forcing.Capture.Signs.Projections.JointPositions
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Pieces
public import TopologyByExample.Forcing.Capture.Signs.Projections.Reindex
public import TopologyByExample.Forcing.Capture.Signs.Certificates.SampleTests

/-!
# Joint requests on a common basis

A moving variable selected by a configuration letter comes with a
countable list of possible values. A common basis for these lists and
the input fields therefore also contains the selected variables. Read
the positions of the variables and move all fields to this basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Capture.Trace Germ Language Walsh Program

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B W v t e f : ZFSet.{u}}
  {m : Language.{u}} {n p : ℕ}

/-- The position of a joint variable in an old list is arithmetic in the pair. -/
theorem Germ.joint_slot {α : Type*} [Codec m α] (hv : Basis m.space m.tests W v)
    (hf : f ∈ arraysOn m.space m.tests m.space) :
    m.Fn fun w _ (_ : α) ↦ slot v (unpack w).1 (atLetter f (unpack w).1 (unpack w).2) := by
  let R w a := ∃ y ∈ m.space, row v (ZFSet.pair (unpack w).1 (unpack a).2) y ∧
    row f (ZFSet.pair (unpack w).1 (unpack w).2) y
  have hr : Binary m.space m.tests R := by
    unfold R
    trace_def m.alg [binary_row m.alg hv.mem, binary_row m.alg (ZFSet.mem_sep.mp hf).1]
  have h : m.Arith fun w _ (p : α × ℕ) ↦
      seq v (unpack w).1 p.2 = atLetter f (unpack w).1 (unpack w).2 := by
    refine Arith.start hr ?_
    rintro w hw ⟨i,j⟩
    obtain ⟨ht, hz⟩ := m.alg.projections hw
    simp only [R, write_pair, write_nat, unpack_pair, hv.at_iff ht (zfNat_mem_omega j),
      row_atLetter hf ht hz]
    exact ⟨fun ⟨_, _, h, h'⟩ ↦ h.trans h'.symm,
      fun h ↦ ⟨_, atLetter_mem hf ht hz, h, rfl⟩⟩
  exact (h.or ((Arith.not (Arith.ex (h.pull (Simple.id.fst.fst.pair Simple.id.snd)))).and
    (Arith.eq Simple.id.snd.fn (Fn.const 0)))).of_iff fun _ hw _ _ _ ↦
      (slot_eq hv (m.alg.projections hw).1 _).symm

/-- A coefficient table can be read on pairs of arbitrary configurations. -/
theorem Program.joint_series {α : Type*} [Codec m α] [Numerical m] (he : e ∈ m.tests) :
    m.Expansion fun w _ (_ : α) ↦ series e (ZFSet.pair (unpack w).1 (unpack w).2) := by
  let R w a := row e (ZFSet.pair (unpack w).1 (unpack w).2)
    (ZFSet.pair (unpack (unpack a).1).2 (unpack a).2)
  have hr : Binary m.space m.tests R := by
    unfold R
    trace_def m.alg [binary_row m.alg he]
  unfold Expansion series
  apply Scalar.amount
  refine Arith.start hr ?_
  rintro w _ ⟨⟨i,s⟩,q⟩
  simp only [R, write_pair, unpack_pair]
  rfl

/-- A finite request for signs and residual estimates on a configuration alphabet. -/
structure JointMotive (S B W : ZFSet.{u}) (n p : ℕ) where
  /-- The moving variables. -/
  names : Fin n → ZFSet.{u}
  /-- Each one is a measurable function of parameter and letter. -/
  arrays : ∀ i, names i ∈ arraysOn S B S
  /-- Each variable has a countable list of possible values. -/
  lists : Fin n → ZFSet.{u}
  /-- The lists are measured on the old pool. -/
  listed : ∀ i, Basis S B W (lists i)
  /-- Each series comes with a basis. -/
  bases : Fin p → ZFSet.{u}
  /-- The bases use variables from the old pool. -/
  valid : ∀ j, Basis S B W (bases j)
  /-- Coefficient tables. -/
  tables : Fin p → ZFSet.{u}
  /-- The tables are measurable. -/
  written : ∀ j, tables j ∈ B

namespace JointMotive

variable (A : JointMotive S B W n p)

/-- The selected variables stay on the given lists. -/
def Allowed (t : ZFSet.{u}) :=
  ∀ z ∈ S, ∀ i, atLetter (A.names i) t z ∈ Set.range (seq (A.lists i) t)

/-- The position of each variable on the common basis. -/
def index (v t z : ZFSet.{u}) (i : Fin n) := slot v t (atLetter (A.names i) t z)

/-- The input field at one parameter and letter. -/
def field (t z : ZFSet.{u}) (j : Fin p) := series (A.tables j) (ZFSet.pair t z)

/-- Move the series to the common basis. -/
def moved (v t z : ZFSet.{u}) (j : Fin p) :=
  carry (move v t (A.bases j) t) (A.field t z j)

/-- One basis contains the variables of all the lists and all the fields. -/
structure Includes (v t : ZFSet.{u}) : Prop where
  /-- Every support list is included. -/
  lists : ∀ i, Set.range (seq (A.lists i) t) ⊆ Set.range (seq v t)
  /-- Every field basis is included. -/
  bases : ∀ j, Set.range (seq (A.bases j) t) ⊆ Set.range (seq v t)

theorem common (D : Frame V S X B) (hs : Stored V S B) (hw : W ∈ B) (hω : ZFSet.omega ⊆ W) :
    ∃ v, Basis S B W v ∧ ∀ t ∈ S, A.Includes v t := by
  have h := (Set.finite_range A.lists).union (Set.finite_range A.bases)
  obtain ⟨v, hv, he⟩ := common_basis D hs hw hω h (by
    rintro _ (⟨i, rfl⟩ | ⟨j, rfl⟩)
    · exact (A.listed i).toArray
    exact (A.valid j).toArray)
  refine ⟨_, hv, fun t ht ↦ ⟨?_, ?_⟩⟩
  · rintro i _ ⟨l, rfl⟩
    exact he t ht _ (.inl ⟨i, rfl⟩) t ht le_rfl l ((A.listed i).pool ht l)
  rintro j _ ⟨l, rfl⟩
  exact he t ht _ (.inr ⟨j, rfl⟩) t ht le_rfl l ((A.valid j).pool ht l)

theorem moved_code [Numerical m] (A : JointMotive m.space m.tests W n p)
    (hv : Basis m.space m.tests W v) (j : Fin p) :
    m.Expansion fun w _ (_ : Fin p) ↦ A.moved v (unpack w).1 (unpack w).2 j := by
  let σ (t : ZFSet.{u}) := move v t (A.bases j) t
  have hm : m.Fn fun t _ i ↦ σ t i := moves (m := m) hv (A.valid j).toArray (q := id) (.var 0)
  have hp : m.Fn fun w _ i ↦ σ (unpack w).1 i :=
    Fn.first (g := fun t i ↦ σ t i) hm
  exact Expansion.carry (m := m) (p := fun w ↦ σ (unpack w).1)
    (F := fun w (_ : Fin p) ↦ A.field (unpack w).1 (unpack w).2 j)
    (joint_series (m := m) (A.written j)) hp

theorem indexes (A : JointMotive m.space m.tests W n p) (hv : Basis m.space m.tests W v) :
    m.Fn fun w _ ↦ A.index v (unpack w).1 (unpack w).2 :=
  Arith.pick (P := fun i w _ (q : Fin n × ℕ) ↦ A.index v (unpack w).1 (unpack w).2 i = q.2)
    (fun i ↦ joint_slot (m := m) (α := Fin n) hv (A.arrays i)) Simple.id.fst.fn

theorem coefficients [Numerical m] (A : JointMotive m.space m.tests W n p)
    (hv : Basis m.space m.tests W v) :
    m.Expansion fun w _ ↦ A.moved v (unpack w).1 (unpack w).2 :=
  Arith.pick (P := fun j w _ (q : (Fin p × Finset ℕ) × Fraction) ↦
    fraction q.2 < A.moved v (unpack w).1 (unpack w).2 j q.1.2)
    (A.moved_code (m := m) hv) Simple.id.fst.fst.fn

theorem readings [Numerical m] (A : JointMotive m.space m.tests W n p)
    (hv : Basis m.space m.tests W v) : SignSample.Readings m (A.index v) (A.moved v) := by
  exact ⟨A.indexes (m := m) hv, A.coefficients (m := m) hv⟩

variable {A}

theorem Includes.lookup (h : A.Includes v t) (ha : A.Allowed t) {z} (hz : z ∈ S) (i : Fin n) :
    seq v t (A.index v t z i) = atLetter (A.names i) t z :=
  seq_slot (h.lists i (ha z hz i))

theorem Includes.value (h : A.Includes v t) (ht : t ∈ S) (Z z : ZFSet.{u}) (j : Fin p) :
    Walsh.value (A.moved v t z j) (signs Z v t) =
      Walsh.value (A.field t z j) (signs Z (A.bases j) t) := by
  rw [moved, value_carry, signs_move (A.valid j) ht (h.bases j)]

end JointMotive

end TopologyByExample.Forcing.CaptureSmall
