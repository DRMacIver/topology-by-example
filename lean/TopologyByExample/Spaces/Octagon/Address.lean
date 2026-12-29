/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Complementary
public import TopologyByExample.Spaces.Octagon.Roots
public import Mathlib.Logic.Equiv.Fin.Basic

/-!
# Sheet labels around each core

For each multiplicity p group the sheets into blocks of p. The sheets
numbered zero and one lie in the same block and differ by one step in
the chosen cyclic direction. The offsets within a block account for
every root of a prescribed point on the core.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Sheets

/-- A common sheet set for all six multiplicities. -/
abbrev Sheet := Fin 60

variable (b : Bool) (i : Fin 3)

/-- Blocks of adjacent sheets over a core. -/
abbrev Block := Fin (60 / mult b i)

theorem factor : 60 / mult b i * mult b i = 60 := by
  revert b i
  decide

/-- Divide a sheet number into a block and a position within that block. -/
def address : Sheet ≃ Block b i × Fin (mult b i) :=
  (finCongr (factor b i).symm).trans finProdFinEquiv.symm

/-- A block corresponds to one lifted core circle. -/
def block (s : Sheet) : Block b i := (address b i s).1

/-- A label corresponds to the position of one spoke at a lifted core. -/
def label (s : Sheet) : Fin (mult b i) := (address b i s).2

theorem block_one : block b i 1 = block b i 0 := by
  revert b i
  decide

theorem label_zero : (label b i 0).val = 0 := by
  revert b i
  decide

theorem label_one : (label b i 1).val = 1 := by
  revert b i
  decide

/-- The angular offset for the indicated sheet. -/
def offset (s : Sheet) : Turn := step (mult b i) (twist i) (label b i s).val

@[simp] theorem offset_zero : offset b i 0 = 0 := by
  rw [offset, label_zero, Nat.cast_zero, step_zero]
theorem offset_one : offset b i 1 = step (mult b i) (twist i) 1 := by
  rw [offset, label_one, Nat.cast_one]

@[simp] theorem wind_offset (s : Sheet) : wind (mult b i) (offset b i s) = 0 :=
  wind_step_nat (mult_pos b i) _ _

theorem unique (s t : Sheet) (h : block b i s = block b i t)
    (he : offset b i s = offset b i t) : s = t :=
  (address b i).injective (Prod.ext h
    (step_injective (twist_sign i) (a₁ := label b i s) (a₂ := label b i t) he))

theorem lift (u : Block b i) (x y : Turn)
    (he : wind (mult b i) y = wind (mult b i) x) :
    ∃ s, block b i s = u ∧ x + offset b i s = y := by
  obtain ⟨j, hj⟩ := step_surjective (mult_pos b i) (twist_sign i) (y - x)
    (by rw [wind_sub, he, sub_self])
  obtain ⟨s, hs⟩ := (address b i).surjective (u, j)
  have h₁ : block b i s = u := congrArg Prod.fst hs
  have h₂ : label b i s = j := congrArg Prod.snd hs
  exact ⟨s, h₁, by rw [offset, h₂, hj, add_sub_cancel]⟩

end TopologyByExample.CWOctagon.Sheets
