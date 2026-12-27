/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaSupports
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Testing weak contractibility in Σ-products

An image of a separable domain lies in a countable subproduct. Its
coordinate homotopies can be combined in that subproduct.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

open ContinuousMap LocalHomotopy

variable {A X : Type*} [TopologicalSpace X] [T1Space X] {b : A → X}

/-- A continuous map from a separable space is nullhomotopic as soon as
each one of its coordinates is nullhomotopic. -/
theorem null_of_coordinates {Y : Type*} [TopologicalSpace Y] [SeparableSpace Y]
    (f : C(Y, sigmaSet b))
    (h : ∀ i, ((⟨project i, continuous_project i⟩ : C(sigmaSet b, X)).comp f).Nullhomotopic) :
    f.Nullhomotopic := by
  obtain ⟨C, hc, hs⟩ := separable_support f.continuous
  choose z hz using h
  let H (i : A) := (hz i).some
  refine ⟨fill b hc (fun i ↦ z i), ⟨{
    toFun := fun p ↦ fill b hc (fun i ↦ H i p)
    continuous_toFun := (continuous_fill b hc).comp
      (continuous_pi fun i ↦ (H i).continuous)
    map_zero_left := fun y ↦ ?_
    map_one_left := fun y ↦ ?_
  }⟩⟩
  · exact (congrArg (fill b hc) (show (fun i : C ↦ H i (0, y)) = read C (f y) from
      funext fun i ↦ (H i).map_zero_left y)).trans (fill_read hc (hs y))
  exact congrArg (fill b hc) (funext fun i ↦ (H i).map_one_left y)

/-- Weak contractibility passes both ways between a nonempty power
with countable supports and its factor. -/
theorem weak_iff [Nonempty A] : WeakContractible (sigmaSet b) ↔ WeakContractible X := by
  obtain ⟨i⟩ := ‹Nonempty A›
  constructor
  · intro h
    refine ⟨⟨b i⟩, fun n f ↦ ?_⟩
    let u : C(X, sigmaSet b) := ⟨line (base b) i, continuous_line _ _⟩
    let v : C(sigmaSet b, X) := ⟨project i, continuous_project i⟩
    convert! (h.2 n (u.comp f)).comp_right v using 1
    ext y
    exact (project_line _ _ _).symm
  exact fun h ↦ ⟨inferInstance, fun n f ↦ null_of_coordinates f fun i ↦ h.2 n _⟩

end TopologyByExample.HomogeneousSigma
