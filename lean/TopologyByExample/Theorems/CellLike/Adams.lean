/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Successive

/-!
# The free resolution of a class

Assemble the successive free covers into a nonnegative complex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Generators

namespace Adams

open Syzygy

/-- The free systems with a zero term adjoined at index zero. -/
abbrev obj (m : ℕ) : ℕ → Generators
  | 0 => empty
  | i + 1 => (term m i).free

/-- The differential out of the i-th ordinary term. -/
abbrev delta (m : ℕ) : ∀ i, (obj m (i + 1)).Map (obj m i)
  | 0 => 0
  | i + 1 => (arrow m i).map

/-- The free complex for a single class in degree m. -/
def complex (m : ℕ) : FreeComplex where
  obj := obj m
  delta := delta m
  bottom := rfl
  consecutive i := by
    cases i with
    | zero =>
      apply Map.ext
      intro p x
      rfl
    | succ i => exact (arrow m i).consecutive (arrow m (i + 1))

theorem positive (m i : ℕ) (hi : 0 < i) : (complex m).ExactAt i := by
  cases i with
  | zero => omega
  | succ i => exact (arrow m i).fills (arrow m (i + 1))

theorem eventuallyExact (m : ℕ) : (complex m).EventuallyExact := by
  intro i
  cases i with
  | zero => exact ⟨m + 1, Syzygy.Link.initial (arrow m 0)⟩
  | succ i => exact ⟨0, fun n _ ↦ positive m _ (Nat.succ_pos i) n⟩

theorem degree (m i : ℕ) : ((complex m).obj (i + 1)).Starts (m + i) := starts_term m i

end Adams

end TopologyByExample.CellLike
