/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Fresh

/-!
# An initial family of independent Cohen coordinates

Restricting to these coordinates alone, or omitting any one of them, gives
a window of the iteration. Each Cohen real is new over the window consisting
of all the others.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Preparation.Engine

variable {I L ι : Type u} [Zero L] {d : Layout I}

/-- An indexed collection of different Cohen coordinates with empty past. -/
structure Roots (E : Engine d L) (ι : Type u) where
  /-- Coordinate of each real. -/
  pos : ι → I
  /-- Different indices give different coordinates. -/
  inj : Function.Injective pos
  /-- Each of the coordinates is independent of the others. -/
  first : ∀ j, d.before (pos j) = ⊥
  /-- Finite stems read at the coordinates. -/
  cohen : ∀ j, E.Cohen (pos j)

namespace Roots

variable {E : Engine d L} (a : E.Roots ι)

/-- The subiteration containing exactly these coordinates. -/
def window : Window d where
  region := Set.range a.pos
  down := by
    rintro _ ⟨j, rfl⟩ i hi
    change i ∈ d.before (a.pos j) at hi
    rw [a.first] at hi
    exact False.elim hi

/-- The smaller window omitting one coordinate. -/
def without (j : ι) : Window d where
  region := (a.window : Set I) \ {a.pos j}
  down := by
    rintro _ ⟨⟨k, rfl⟩, _⟩ i hi
    change i ∈ d.before (a.pos k) at hi
    rw [a.first] at hi
    exact False.elim hi

theorem without_le (j : ι) : a.without j ≤ a.window := fun _ h => h.1

theorem missing (j : ι) : a.pos j ∉ a.without j := fun h => h.2 rfl

theorem mem (j : ι) : a.pos j ∈ a.window := Set.mem_range_self _

/-- The names in the small window. -/
def names (j : ι) : RealName (E.Val a.window) := (a.cohen j).read (a.mem j)

/-- The same names in the whole iteration. -/
def reals (j : ι) : RealName (E.Val ⊤) := (a.cohen j).read (show a.pos j ∈ (⊤ : Window d)
  from trivial)

theorem map_names (j : ι) : mapReal (E.emb le_top) (a.names j) = a.reals j :=
  (a.cohen j).map_read le_top (a.mem j)

theorem distinct : Pairwise fun i j => realEq (a.reals i) (a.reals j) = ⊥ := by
  intro i j hij
  have hj : a.pos j ∈ a.without i := ⟨a.mem j, fun h => hij (a.inj h).symm⟩
  have he := (a.cohen i).different (a.without_le i) (a.missing i) (a.mem i)
    ((a.cohen j).read hj)
  rw [(a.cohen j).map_read] at he
  rw [← a.map_names, ← a.map_names, ← map_realEq]
  change realEq (a.names i) (a.names j) = ⊥ at he
  rw [he, map_bot]

end Roots

end TopologyByExample.Forcing.Preparation.Engine
