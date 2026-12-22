/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInflationPoints

/-!
# Transferring prescribed cut points through indiscrete fibres

When the cut points downstairs are precisely the closed points,
the same is true upstairs. If some cut point is isolated and nonclosed,
retaining the nonclosed isolated points suffices to retain a cut point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

/-- The disconnected punctures are precisely those at closed points. -/
@[expose] def ClosedCuts (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ¬IsPreconnected ({x}ᶜ : Set X) ↔ IsClosed ({x} : Set X)

/-- Every disconnected puncture is at a nonclosed isolated point. -/
@[expose] def IsolatedCuts (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ¬IsPreconnected ({x}ᶜ : Set X) →
    IsOpen ({x} : Set X) ∧ ¬IsClosed ({x} : Set X)

private theorem quotient_fibres (e : SeparationQuotient Y ≃ₜ X) :
    ∃ (m : X → Cardinal.{u}) (p : Y → X), IndiscreteFibres m p :=
  ⟨_, e ∘ SeparationQuotient.mk, e.isInducing.comp SeparationQuotient.isInducing_mk,
    e.surjective.comp SeparationQuotient.surjective_mk, fun _ ↦ rfl⟩

/-- If exactly the closed points of a connected quotient are cuts, a
closed point in the total space is necessary and sufficient for a cut. -/
theorem closed_cut_iff (e : SeparationQuotient Y ≃ₜ X) [PreconnectedSpace X]
    (hc : ClosedCuts X) : HasCutPoint Y ↔ HasClosedPoint Y := by
  obtain ⟨m, p, h⟩ := quotient_fibres e
  rw [h.cut_iff, h.endpoints.2, and_iff_right (inferInstance : PreconnectedSpace X)]
  exact exists_congr fun x ↦ and_congr_left' (hc x)

/-- If all cuts of a quotient are isolated, a cut in the total space
requires an isolated point. -/
theorem isolated_of_cut (e : SeparationQuotient Y ≃ₜ X)
    (hc : IsolatedCuts X) (hy : HasCutPoint Y) : HasIsolatedPoint Y := by
  obtain ⟨m, p, h⟩ := quotient_fibres e
  obtain ⟨_, x, hn, hm⟩ := h.cut_iff.mp hy
  exact h.endpoints.1.mpr ⟨x, (hc x hn).1, hm⟩

/-- An isolated, nonclosed point disconnects a preconnected space. -/
@[expose] def HasIsolatedCut (X : Type u) [TopologicalSpace X] : Prop :=
  PreconnectedSpace X ∧ ∃ x : X, IsOpen ({x} : Set X) ∧ ¬IsClosed ({x} : Set X) ∧
    ¬IsPreconnected ({x}ᶜ : Set X)

/-- Specialise the test when all cut points are isolated and nonclosed. -/
theorem IsolatedCuts.hasIsolatedCut (hc : IsolatedCuts X) (hx : HasCutPoint X) :
    HasIsolatedCut X := by
  obtain ⟨x, hn⟩ := hx.exists_point
  exact ⟨hx.toPreconnectedSpace, x, (hc x hn).1, (hc x hn).2, hn⟩

/-- Retaining all nonclosed isolated points retains a cut of this kind. -/
theorem keep_isolated_cut (h : IndiscreteFibres m p) {A : Prop}
    (hs : ∀ x : X, A → IsOpen ({x} : Set X) → ¬IsClosed ({x} : Set X) → m x = 1)
    (ha : A) (hc : HasIsolatedCut X) : HasCutPoint Y := by
  obtain ⟨hp, x, ho, hn, hx⟩ := hc
  exact h.cut_iff.mpr ⟨hp, x, hx, hs _ ha ho hn⟩

end TopologyByExample.MarkedFibres.InfiniteBase
