/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Adams

/-!
# The looped resolutions of a single class

At each stage the incoming image becomes the target for the
next differential. The image is a kernel before the last loop.
All looped resolutions retain the lifting property for
polynomial functionals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Generators

namespace Adams

/-- The chosen complex after l loopings. -/
abbrev stage (m l : ℕ) := (complex m).iter l

/-- The free term at a given level of the resolution. -/
abbrev system (m l i : ℕ) := (stage m l).obj (i + 1)

/-- The incoming map at this term. -/
abbrev incoming (m l i : ℕ) := (stage m l).delta (i + 1)

theorem starts (m l i : ℕ) : (system m l i).Starts (m + i - l) :=
  (complex m).start_iter (degree m i) l

theorem full (m l i : ℕ) (h : l < i) : (stage m l).ExactAt i :=
  (complex m).exact_iter (positive m) l i h

theorem fill (m i : ℕ) (n : ℕ) :
    Fills (incoming m i (i + 1)) (incoming m i i) n :=
  full m i (i + 1) (Nat.lt_succ_self _) n

theorem lift (m l i : ℕ) {f : (system m l i).Functional}
    (hf : Kills f (incoming m l i)) :
    ∃ g : ((stage m l).obj i).Functional, ∀ p x,
      g.form p (((stage m l).delta i).atDegree p x) = f.form p x :=
  (complex m).functional_lift (eventuallyExact m) l i hf

theorem vanish (m l : ℕ) {f : (system m l 0).Functional}
    (hf : Kills f (incoming m l 0)) (p : ℕ) (x : (system m l 0).V p) : f.form p x = 0 := by
  obtain ⟨g, hg⟩ := lift m l 0 hf
  rw [← hg, (stage m l).bottom, Map.zero_at, map_zero]

end Adams

end TopologyByExample.CellLike
