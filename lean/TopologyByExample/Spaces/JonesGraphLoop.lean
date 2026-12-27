/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphArrows

/-!
# Entry and exit coordinates of a signed loop

One description specifies the input of the transformation on each
edge. A second description specifies the exit of each edge, letting
the connectors determine the entries.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.JonesGraph

open Arrows

/-- An oriented cycle of transformations separated by connectors. -/
structure Loop (n : ℕ) (F : Type) where
  /-- True means forward, false backward. -/
  sign : Edge n → Bool
  /-- The transformation associated to each edge. -/
  edge : Edge n → F
  /-- The connector coming into each edge. -/
  join : Edge n → F

namespace Loop

variable {n : ℕ} {F : Type} [Arrows F] (c : Loop n F)

/-- Entry i given the exits of all edges. -/
def incoming (z : Edge n → ℝ) (i : Edge n) : ℝ :=
  run (c.join i) (z (prev n i))

/-- Required input for the transformation at i. -/
def input (z : Edge n → ℝ) (i : Edge n) : ℝ :=
  entry (c.sign i) (c.incoming z i) (z i)

/-- Required image at i. -/
def output (z : Edge n → ℝ) (i : Edge n) : ℝ :=
  exit (c.sign i) (c.incoming z i) (z i)

/-- Exit i given the inputs of all edges. -/
def exits (u : Edge n → ℝ) (i : Edge n) : ℝ :=
  exit (c.sign i) (u i) (run (c.edge i) (u i))

/-- The connectors fit the entries determined by the inputs. -/
def Joined (u : Edge n → ℝ) : Prop :=
  ∀ i, c.incoming (c.exits u) i = entry (c.sign i) (u i) (run (c.edge i) (u i))

/-- The transformation at each input gives the required image. -/
def Fits (z : Edge n → ℝ) : Prop :=
  ∀ i, run (c.edge i) (c.input z i) = c.output z i

variable {c} {u z : Edge n → ℝ}

theorem Joined.input (h : c.Joined u) : c.input (c.exits u) = u := by
  funext i
  rw [Loop.input, h, exits, entry_exit]

theorem Joined.fits (h : c.Joined u) : c.Fits (c.exits u) := by
  intro i
  rw [h.input, output, h, exits, exit_entry]

theorem Fits.exits (h : c.Fits z) : c.exits (c.input z) = z := by
  funext i
  rw [Loop.exits, h, input, output, exit_entry]

theorem Fits.joined (h : c.Fits z) : c.Joined (c.input z) := by
  intro i
  rw [h.exits, h, input, output, entry_exit]

theorem fits_iff : c.Fits z ↔
    ∀ i, run (travel (c.sign i) (c.edge i)) (c.incoming z i) = z i := by
  simp only [Fits, input, output, travel_iff]

end Loop

end TopologyByExample.JonesGraph
