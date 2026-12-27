/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorColouring.Successor
public import TopologyByExample.Theorems.Approachability.Constructible
public import TopologyByExample.Cardinals.GchBaseConsistency

/-!
# Weiss's negative partition relation in the constructible universe

Two colours suffice to split all embedded Cantor spaces simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CantorColouring

open Set Filter Topology TopologicalSpace Cardinal

open Forcing

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- Assuming constructibility, every Hausdorff space has a two-colouring
with no monochromatic copy of Cantor space. -/
theorem of_constructible (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    Splittable (univ : Set X) := by
  have hg := Cardinals.gchIn_univ_iff.mp (gchIn_of_satisfies_axL hL)
  apply of_gch hg
  intro μ h hc _
  exact Approachability.weak_approach
    ((satisfies_axL_iff TransitiveModel.trans (mem_univ _)).mp hL) (hg ℵ₀ le_rfl) h.le hc

omit [T2Space X] in
/-- Convert splitting with two colours to the failure of the arrow for countably
many colours. -/
theorem Splittable.not_arrow (h : Splittable (univ : Set X)) :
    ¬∀ c : X → ℕ, ∃ n : ℕ, ∃ f : Cantor → X, IsEmbedding f ∧ ∀ z, c (f z) = n := by
  obtain ⟨c, hc⟩ := h
  intro ha
  obtain ⟨n, f, hf, he⟩ := ha (fun x ↦ (c x).toNat)
  obtain ⟨x, y, hne⟩ := hc f hf (subset_univ _)
  have heq : (c (f x)).toNat = (c (f y)).toNat := (he x).trans (he y).symm
  apply hne
  cases h : c (f y) <;> simpa [h] using heq

end TopologyByExample.CantorColouring
