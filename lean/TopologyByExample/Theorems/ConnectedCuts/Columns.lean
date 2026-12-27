/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Connected
public import TopologyByExample.Theorems.ConnectedCuts.Diagram
import Mathlib.Data.Set.Finite.Lattice

/-!
# Finite changes and the parity split

The two subfamilies consisting of even and odd columns each force every
continuous binary label to be constant. Moreover, no nonconstant continuous
label can violate only finitely many matching constraints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts.Fan

open Filter

variable {Z : Type*} [TopologicalSpace Z] [T25Space Z] {f : Source → Z}

/-- The matching constraints on which a labeling takes different values. -/
def cuts {Z : Type*} (f : Source → Z) : Set Edge := {e | f (old e.1 e.2) ≠ f (young e.1 e.2)}

theorem constant_of_finite (hc : Continuous f) (hf : (cuts f).Finite) :
    ∀ x y, f x = f y := by
  obtain ⟨k, hk⟩ := (hf.image (fun e ↦ e.2.2)).bddAbove
  refine OftenAgrees.constant ?_ hc
  intro n b
  refine Eventually.frequently ?_
  filter_upwards [eventually_gt_atTop k] with m hm
  exact Classical.byContradiction fun h ↦ hm.not_ge (hk ⟨(n, b, m), h, rfl⟩)

theorem finite_cuts_empty (hc : Continuous f) (hf : (cuts f).Finite) : cuts f = ∅ :=
  eq_empty_iff_forall_notMem.mpr fun _ h ↦ h (constant_of_finite hc hf _ _)

/-- The constraints in the even columns. -/
def evenColumns : Set Edge := {e | e.2.2 % 2 = 0}

/-- A subfamily already forces continuous binary labels to be constant. -/
def Sufficient (D : Set Edge) : Prop :=
  ∀ f : Source → Bool, Continuous f → Disjoint D (cuts f) → ∀ x y, f x = f y

theorem even_sufficient : Sufficient evenColumns := by
  intro f hc hd
  refine OftenAgrees.constant ?_ hc
  intro n b
  apply frequently_atTop.mpr
  intro m
  refine ⟨2 * m, by omega, ?_⟩
  exact Classical.byContradiction fun h ↦ Set.disjoint_left.mp hd
    (show (n, b, 2 * m) ∈ evenColumns from show (2 * m) % 2 = 0 by omega) h

theorem odd_sufficient : Sufficient evenColumnsᶜ := by
  intro f hc hd
  refine OftenAgrees.constant ?_ hc
  intro n b
  apply frequently_atTop.mpr
  intro m
  refine ⟨2 * m + 1, by omega, ?_⟩
  exact Classical.byContradiction fun h ↦ Set.disjoint_left.mp hd
    (show (n, b, 2 * m + 1) ∈ evenColumnsᶜ from show (2 * m + 1) % 2 ≠ 0 by omega) h

end TopologyByExample.ConnectedCuts.Fan
