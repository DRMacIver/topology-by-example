/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CommutingPairs.Paths
public import TopologyByExample.Theorems.AveragedCones
import all TopologyByExample.Theorems.AveragedCones

/-!
# Based edge classes of singular simplices

The edge classes compose across each triangle. Closing the two ends
of a based loop mapped into the space gives exactly its image under
the induced endomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Convexity Path.Homotopic.Quotient
open scoped unitInterval

namespace TopologyByExample.PolygonCover

/-- Domain of a singular simplex. -/
abbrev Dom (n : ℕ) := StdSimplex ℝ (Fin (n + 1))

/-- A singular simplex. -/
abbrev Sim (X : Type*) [TopologicalSpace X] (n : ℕ) := C(Dom n, X)

variable {X : Type*} [TopologicalSpace X] [PathConnectedSpace X] (x : X)
  {n : ℕ} {a b c d : X}

/-- Close any path class with its two whiskers. -/
def based (p : Arc a b) : Loops x := close (whisker x a) p (whisker x b)

theorem based_same (p : Path a b) (q : Path c d) (h : ∀ t, p t = q t) :
    based x (mk p) = based x (mk q) := by
  obtain rfl : a = c := by simpa using h 0
  obtain rfl : b = d := by simpa using h 1
  rw [show p = q from Path.ext (funext h)]

/-- Follow a path in the domain of a simplex between two given points. -/
def track (s : Sim X n) (u v : Dom n) : Loops x :=
  based x ((mk (PathConnectedSpace.somePath u v)).map s)

theorem track_comp {m : ℕ} (s : Sim X n) (f : C(Dom m, Dom n)) (u v : Dom m) :
    track x (s.comp f) u v = track x s (f u) (f v) :=
  congrArg (based x) (AveragedCones.tr_comp s f u v)

theorem track_trans (s : Sim X n) (u v w : Dom n) :
    track x s u v * track x s v w = track x s u w := by
  unfold track based
  rw [close_mul]
  exact congrArg (based x) (AveragedCones.tr_trans s u v w)

/-- The loop associated to one side. -/
def side (s : Sim X n) (i j : Fin (n + 1)) : Loops x :=
  track x s (.single i) (.single j)

theorem side_trans (s : Sim X n) (i j k : Fin (n + 1)) :
    side x s i j * side x s j k = side x s i k :=
  track_trans x s _ _ _

theorem side_face (s : Sim X (n + 1)) (k : Fin (n + 2)) (i j : Fin (n + 1)) :
    side x (s.comp (stdFaceMap k)) i j = side x s (k.succAbove i) (k.succAbove j) := by
  simp only [side, track_comp, stdFaceMap, ContinuousMap.coe_mk,
    StdSimplex.map_single]

theorem side_path (p : Path a b) : side x (pathToSimplex p) 0 1 = based x (mk p) := by
  have h : side x (pathToSimplex p) 0 1 = based x (mk (simplexToPath (pathToSimplex p))) :=
    congrArg (based x) (AveragedCones.tr_path _ (simplexToPath (ContinuousMap.id (Dom 1))))
  refine h.trans (based_same x _ p ?_)
  intro t
  simp [simplexToPath, pathToSimplex]
  rfl

theorem side_map (p : Path x x) (f : C(X, X)) :
    side x (f.comp (pathToSimplex p)) 0 1 = induced x f (travel (mk p)) := by
  change side x (pathToSimplex (p.map f.continuous)) 0 1 = _
  rw [side_path, mk_map]
  rfl

end TopologyByExample.PolygonCover
