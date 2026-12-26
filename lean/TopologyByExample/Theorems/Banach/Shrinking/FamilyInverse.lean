/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Inverting families of interval maps

Compactness of the interval gives simultaneous continuity of the inverses
from continuity of the forward maps.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

variable {A : Type*} [TopologicalSpace A] {T : A × I → I}

/-- A continuous inverse varying with the parameter. -/
theorem exists_interval_inverse (hc : Continuous T)
    (hz : ∀ a, T (a, 0) = 0) (he : ∀ a, T (a, 1) = 1)
    (hs : ∀ a, StrictMono fun t ↦ T (a, t)) :
    ∃ S : A × I → I, Continuous S ∧ (∀ a t, T (a, S (a, t)) = t) ∧
      ∀ a t, S (a, T (a, t)) = t := by
  have h (p : A × I) : ∃ s : I, T (p.1, s) = p.2 := by
    have ht : Continuous (fun s : I ↦ T (p.1, s)) :=
      hc.comp (continuous_const.prodMk continuous_id)
    exact intermediate_value_univ 0 1 ht (show p.2 ∈ Icc (T (p.1, 0)) (T (p.1, 1)) by
      rw [hz, he]
      exact p.2.property)
  choose S hS using h
  have hg : Function.graph S =
      {p : (A × I) × I | T (p.1.1, p.2) = p.1.2} := by
    ext p
    change S p.1 = p.2 ↔ T (p.1.1, p.2) = p.1.2
    exact ⟨fun heq ↦ heq ▸ hS p.1, fun heq ↦ (hs p.1.1).injective
      ((hS p.1).trans heq.symm)⟩
  refine ⟨S, continuous_of_isClosed_graph ?_, fun a t ↦ hS (a, t),
    fun a t ↦ (hs a).injective (hS (a, T (a, t)))⟩
  rw [hg]
  exact isClosed_eq (hc.comp ((continuous_fst.comp continuous_fst).prodMk continuous_snd))
    (continuous_snd.comp continuous_fst)

end TopologyByExample.Banach.Shrinking
