/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Connected

/-!
# Finite sets in nontrivial preconnected T₁ spaces

Every punctured neighborhood filter is nontrivial, so deleting finitely
many points leaves a dense set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X] [PreconnectedSpace X] [Nontrivial X]

/-- No finite set in a nontrivial preconnected T₁ space has interior. -/
theorem dense_compl_finite_of_preconnected {S : Set X} (hS : S.Finite) : Dense Sᶜ := by
  have : ConnectedSpace X := ⟨inferInstance⟩
  simpa only [Set.sdiff_eq, univ_inter] using dense_univ.sdiff_finite hS

/-- A nontrivial preconnected T₁ space has no isolated point. -/
theorem not_isOpen_singleton_of_preconnected (x : X) : ¬IsOpen ({x} : Set X) :=
  dense_compl_singleton_iff_not_open.mp (dense_compl_finite_of_preconnected (finite_singleton x))

end TopologyByExample
