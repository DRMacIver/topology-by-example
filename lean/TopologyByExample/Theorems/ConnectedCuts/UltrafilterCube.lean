/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.PartialFlip
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# A free ultrafilter fails the Baire property

On a binary cube we identify each point with the set where its value
is true. Every ultrafilter is carried to its complement by the full
flip. For a free ultrafilter even a flip leaving finitely many bits
unchanged does this.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Cube

open Filter

variable {D : Type*}

/-- The subset of indices chosen by a binary sequence. -/
def chosen (a : D → Bool) : Set D := {d | a d = true}

/-- A family of sets represented by its binary indicators. -/
def family (U : Ultrafilter D) : Set (D → Bool) := {a | chosen a ∈ U}

theorem flip_compl (U : Ultrafilter D) : flip ∅ ⁻¹' family U = (family U)ᶜ := by
  ext a
  have he : chosen (flip ∅ a) = (chosen a)ᶜ := by
    ext i
    simp [chosen, flip]
  change chosen (flip ∅ a) ∈ U ↔ chosen a ∉ U
  rw [he]
  exact Ultrafilter.compl_mem_iff_notMem

theorem flip_free {U : Ultrafilter D} (h : (U : Filter D) ≤ cofinite)
    (F : Set D) (hf : F.Finite) (a : D → Bool) : flip F a ∈ family U ↔ a ∉ family U := by
  change chosen (flip F a) ∈ U ↔ chosen a ∉ U
  rw [← Ultrafilter.compl_mem_iff_notMem]
  have he (i : D) (hi : i ∈ Fᶜ) : i ∈ chosen (flip F a) ↔ i ∈ (chosen a)ᶜ := by
    simp [chosen, flip, show i ∉ F from hi]
  have hu : Fᶜ ∈ (U : Filter D) := h hf.compl_mem_cofinite
  constructor
  · exact fun hs ↦ mem_of_superset (inter_mem hu hs) fun i hi ↦ (he i hi.1).mp hi.2
  exact fun hs ↦ mem_of_superset (inter_mem hu hs) fun i hi ↦ (he i hi.1).mpr hi.2

/-- A free ultrafilter on any index type, viewed in the binary cube,
does not have the Baire property. -/
theorem not_baire_of_free {U : Ultrafilter D} (h : (U : Filter D) ≤ cofinite) :
    ¬ BaireMeasurableSet (family U) :=
  not_baire_of_flip (flip_free h)

end Cube

end TopologyByExample.ConnectedCuts
