/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.BookBasis
public import TopologyByExample.Spaces.Octagon.CrossSpan

/-!
# Bases in the product factors

Fix bases in all degrees. On the right use the preferred generators in
degrees zero and three, and on the left no special basis is required.
The other groups of the double vanish, and the only remaining group of
the book is free abelian.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon

variable {X : Type} [TopologicalSpace X]

/-- A choice of basis in all degrees. -/
structure Bases (X : Type) [TopologicalSpace X] where
  /-- The set of indices in each degree. -/
  indices : ℕ → Type
  /-- The basis in that degree. -/
  basis : ∀ n, Module.Basis (indices n) ℤ (H X n)

/-- Choose bases of a space with free homology. -/
def Bases.choose (hf : ∀ n, Module.Free ℤ (H X n)) : Bases X := by
  letI := hf
  exact ⟨fun n ↦ Module.Free.ChooseBasisIndex ℤ (H X n),
    fun n ↦ Module.Free.chooseBasis ℤ (H X n)⟩

/-- No particular choice matters for the first factor. -/
def Surface.bases : Bases Surface := .choose Surface.free

/-- No particular choice matters for the spines either. -/
def Core.bases (b : Bool) : Bases (Core b) := .choose (Core.free b)

/-- The canonical basis of a zero module. -/
def emptyBasis {M : Type} [AddCommGroup M] [Module ℤ M] (h : Subsingleton M) :
    Module.Basis Empty ℤ M := by
  have := h
  exact Module.Basis.empty M

namespace Double

/-- Use singleton indices in degrees zero and three. -/
def indices : ℕ → Type
  | 0 => Unit
  | 3 => Unit
  | _ => Empty

/-- The point and orientation generators of the double. -/
def basis : ∀ n, Module.Basis (indices n) ℤ (H Double n)
  | 0 => (point_generator Double).basis
  | 1 => emptyBasis vanish_one
  | 2 => emptyBasis vanish_two
  | 3 => orientation_generator.basis
  | n + 4 => emptyBasis (vanish n)

theorem basis_zero : basis 0 () = pointClass Double := (point_generator Double).basis_apply ()
theorem basis_three : basis 3 () = orientation := orientation_generator.basis_apply ()

end Double

namespace Book

/-- Use the three adjacent doubles in dimension three. -/
def indices : ℕ → Type
  | 0 => Unit
  | 1 => Empty
  | 2 => (Bases.choose free).indices 2
  | 3 => Fin 3
  | _ + 4 => Empty

/-- Bases adapted to the inclusions of the doubles. -/
def allBases : ∀ n, Module.Basis (indices n) ℤ (H Book n)
  | 0 => (point_generator Book).basis
  | 1 => emptyBasis vanish_one
  | 2 => (Bases.choose free).basis 2
  | 3 => basis
  | n + 4 => emptyBasis (vanish n)

theorem allBases_zero : allBases 0 () = pointClass Book := (point_generator Book).basis_apply ()
theorem allBases_three (i : Fin 3) : allBases 3 i = basis i := rfl

end Book

theorem double_product_free (b : Bases X) (n : ℕ) : Module.Free ℤ (H (X × Double) n) :=
  product_free b.basis Double.basis n

theorem book_product_free (b : Bases X) (n : ℕ) : Module.Free ℤ (H (X × Book) n) :=
  product_free b.basis Book.allBases n

end TopologyByExample.CWOctagon
