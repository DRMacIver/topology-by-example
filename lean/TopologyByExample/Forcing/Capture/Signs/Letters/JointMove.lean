/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Names.JointTables
public import TopologyByExample.Forcing.Capture.Signs.Projections.Reindex
public import TopologyByExample.Forcing.Capture.Signs.Projections.VariableList

/-!
# Reindexing a joint array on a fixed basis

Take the position of each letter in the given configuration basis.
When these positions are distinct they provide the embedding used to
carry the numerical field to the common basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Germ

open Capture.Trace Language

variable {m : Language.{u}} {W v f : ZFSet.{u}}

/-- Read the positions of the variables of a single letter. -/
def jointSlots (v f t z : ZFSet.{u}) (i : ℕ) :=
  slot v t (atLetter f (joinArg t i) z)

/-- Use these positions for an embedding whenever possible. -/
def jointMove (v f t z : ZFSet.{u}) := embed (jointSlots v f t z)

/-- Arithmetic comparisons against a basis suffice to read the positions. -/
theorem slot_code (hv : Basis m.space m.tests W v) {a : ZFSet.{u} → ZFSet.{u}}
    (ha : ∀ t ∈ m.space, a t ∈ m.space) {g : ZFSet.{u} → ℕ → ZFSet.{u}}
    (h : m.Arith fun w _ (p : ℕ × ℕ) ↦ seq v (a w) p.2 = g w p.1) :
    m.Fn fun w _ i ↦ slot v (a w) (g w i) := by
  have he : m.Arith fun w _ (p : ℕ × ℕ) ↦ ∃ j, seq v (a w) j = g w p.1 := by
    apply Arith.ex
    exact h.pull (g := fun p : (ℕ × ℕ) × ℕ ↦ (p.1.1, p.2)) (Simple.id.fst.fst.pair Simple.id.snd)
  refine (h.or (he.not.and (Arith.eq Simple.id.snd.fn (Fn.const 0)))).of_iff fun _ ht _ _ _ ↦ ?_
  exact (slot_eq hv (ha _ ht) _).symm

/-- Lookup in a configuration basis is jointly arithmetic in the two parameters. -/
theorem jointSlots_code (hv : Basis m.space m.tests W v)
    (hf : f ∈ arraysOn m.space m.tests m.space) :
    m.Fn fun w _ ↦ jointSlots v f (unpack w).1 (unpack w).2 := by
  have a := m.alg
  let R w p := ∃ y ∈ m.space,
    row v (ZFSet.pair (unpack w).1 (unpack p).2) y ∧
    row f (ZFSet.pair (ZFSet.pair (unpack w).1 (unpack p).1) (unpack w).2) y
  have hR : Binary m.space m.tests R := by
    unfold R
    trace_def a [binary_row a hv.mem, binary_row a (ZFSet.mem_sep.mp hf).1]
  have h : m.Arith fun w _ (p : ℕ × ℕ) ↦ seq v (unpack w).1 p.2 =
      atLetter f (joinArg (unpack w).1 p.1) (unpack w).2 := by
    refine Arith.start hR ?_
    rintro w hw ⟨i, j⟩
    obtain ⟨ht, hz⟩ := a.projections hw
    simp only [R, write_pair, write_nat, unpack_pair, hv.at_iff ht (zfNat_mem_omega j),
      joinArg, row_atLetter hf (a.pair ht (a.nat (zfNat_mem_omega i))) hz]
    exact ⟨fun ⟨_, _, h, h'⟩ ↦ h.trans h'.symm,
      fun h ↦ ⟨_, atLetter_mem hf (arg_mem a ht i) hz, h, rfl⟩⟩
  exact slot_code hv (a := fun w ↦ (unpack w).1) (fun _ hw ↦ (a.projections hw).1)
    (g := fun w i ↦ atLetter f (joinArg (unpack w).1 i) (unpack w).2) h

/-- The totalized change of basis is arithmetic. -/
theorem jointMove_code (hv : Basis m.space m.tests W v)
    (hf : f ∈ arraysOn m.space m.tests m.space) :
    m.Fn fun w _ i ↦ jointMove v f (unpack w).1 (unpack w).2 i :=
  embedded (jointSlots_code hv hf)

end TopologyByExample.Forcing.CaptureSmall.Germ
