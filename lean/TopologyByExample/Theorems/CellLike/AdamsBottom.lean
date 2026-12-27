/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.AdamsFloors
public import TopologyByExample.Theorems.CellLike.BottomSystem
public import TopologyByExample.Theorems.CellLike.SphereBasis

/-!
# Starting the cohomology test at the sphere generator

Take as first space the ordinary classifier of a single
cocycle of degree m. Classify the normalized facet cochain
on the sphere. The basis of the sphere and the decomposition
of the bottom system give the initial inductive invariant.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Adams

open Generators Syzygy

variable {m : ℕ}

/-- The starting map from the sphere to the bottom classifying space. -/
def startMap (m : ℕ) : Sphere m ⟶ (one m).space :=
  Space.classify (Sphere.normal m) (Sphere.cycle m)

theorem start_gen (m : ℕ) :
    act (startMap m) ((one m).universal.gen.val ()) = cl (Sphere.generator m) := by
  rw [universal_gen]
  simp only [Classifier.fundamental]
  rw [act_cl _ (Classifier.cycle _ _)]
  exact congrArg cl (Space.pull_classify (Sphere.normal m) (Sphere.cycle m))

theorem start_basis (hm : 0 < m) :
    ((one m).universal.gen.simple.pull (startMap m)).Basis := by
  rw [← Family.simple_pull]
  exact Sphere.simple hm rfl (start_gen m)

/-- The bottom link of the resolution. -/
abbrev firstLink (m : ℕ) : (first m).Link (term m 1) := arrow m 0

/-- The bottom stage. -/
def bottom (hm : 0 < m) : Floor m 0 where
  space := (one m).space
  finite := FiniteLevels.classifier (one m).finite True
  k := startMap m
  A := (firstLink m).realization
  W := (one m).universal.gen.simple
  base := start_basis hm
  free := (firstLink m).free hm
  kernel := Values.pre_kernel _ (one m).universal_injective (firstLink m).map

end Adams

end TopologyByExample.CellLike
