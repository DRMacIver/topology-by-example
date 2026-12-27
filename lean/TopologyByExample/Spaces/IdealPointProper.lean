/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointTall
public import TopologyByExample.Spaces.IdealPointBounds

/-!
# The almost discrete case and bounds on the base

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace System

variable {D : Type} (I : System D)

/-- The distinguished point is the only nonisolated point if the ideal is proper. -/
theorem almost_iff : AlmostDiscreteSpace I.Domain ↔ ¬I.Small univ := by
  refine ⟨?_, fun h ↦ ⟨I.star, ?_, I.isolated⟩⟩
  · rintro ⟨x, hx, _⟩ h
    exact hx (I.isOpen_iff.mpr fun _ ↦ I.mono (subset_univ _) h)
  intro ho
  exact h (I.mono (fun d _ ↦ I.point_ne d) (I.isOpen_iff.mp ho rfl))

theorem not_isolated (h : ¬I.Small univ) : ¬IsOpen ({I.star} : Set I.Domain) :=
  fun ho ↦ h (I.mono (fun d _ ↦ I.point_ne d) (I.isOpen_iff.mp ho rfl))

theorem not_tall_of_sequence {x : ℕ → D} (h : Filter.Tendsto (I.point ∘ x) Filter.atTop
    (𝓝 I.star)) : ¬I.Tall :=
  fun ht ↦ (I.orthogonal_range h).1 (I.tall_iff.mp ht _ (I.orthogonal_range h).2)

theorem no_small_univ [Uncountable D] : ¬I.Small univ :=
  fun h ↦ not_countable_univ (I.countable h)

theorem countable_domain [Countable D] : Countable I.Domain :=
  inferInstanceAs (Countable (Option D))

theorem uncountable_domain [Uncountable D] : Uncountable I.Domain :=
  I.injective.uncountable

end System

end TopologyByExample.IdealPoint
