/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CoverKernel
public import TopologyByExample.Theorems.CellLike.FreeComplex

/-!
# Resolving a single class

Begin with the free module on one generator in degree m. Cover
all of it above degree m and successively cover the kernels.
The resulting complex has homology only at the beginning, where
it is concentrated in degree m.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Generators

/-- A free term and the subsystem to be covered. -/
structure Syzygy where
  /-- Current free system. -/
  free : Generators
  /-- Target for the next differential. -/
  rel : free.Stable

namespace Syzygy

/-- A system with no generators. -/
def empty : Generators := ⟨Empty, Empty.elim, FiniteDegrees.of_finite _⟩

/-- One generator in the given degree. -/
abbrev one (m : ℕ) : Generators := ⟨Unit, fun _ ↦ m, FiniteDegrees.of_finite _⟩

/-- The initial term of the resolution. -/
abbrev first (m : ℕ) : Syzygy :=
  ⟨one m, (Stable.ker (0 : (one m).Map empty)).truncate (m + 1)⟩

/-- Pass from a subsystem to a free cover and its kernel. -/
abbrev next (T : Syzygy) : Syzygy :=
  ⟨T.rel.cover, Stable.ker T.rel.projection⟩

/-- A differential with a specified image and kernel. -/
structure Link (T U : Syzygy) where
  /-- Map from U to T. -/
  map : U.free.Map T.free
  image : ∀ {p} {x : T.free.V p}, (∃ y, map.atDegree p y = x) ↔ x ∈ T.rel.part p
  ker : ∀ {p} {x : U.free.V p}, x ∈ U.rel.part p ↔ map.atDegree p x = 0

/-- The differential arising from a free cover. -/
def link (T : Syzygy) : T.Link T.next where
  map := T.rel.projection
  image := T.rel.projection_iff
  ker := Stable.mem_ker

variable {T U W : Syzygy}

theorem Link.consecutive (f : T.Link U) (g : U.Link W) : f.map.comp g.map = 0 := by
  apply Map.ext
  intro p x
  exact f.ker.mp (g.image.mp ⟨x, rfl⟩)

theorem Link.fills (f : T.Link U) (g : U.Link W) (p : ℕ) : Fills g.map f.map p :=
  fun _ hx ↦ g.image.mpr (f.ker.mpr hx)

theorem Link.initial {m : ℕ} (f : (first m).Link U) (p : ℕ) (h : m + 1 ≤ p) :
    Fills f.map (0 : (first m).free.Map empty) p := by
  intro x hx
  apply f.image.mpr
  change x ∈ ((Stable.ker (0 : (one m).Map empty)).truncate (m + 1)).part p
  rw [Stable.trunc_above _ h]
  exact Stable.mem_ker.mpr hx

theorem advance {n : ℕ} (h : T.rel.cover.Starts n) :
    T.next.rel.cover.Starts (n + 1) :=
  T.rel.kernel_starts h

end Syzygy

end TopologyByExample.CellLike
