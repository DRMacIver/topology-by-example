/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedSparseSize
public import TopologyByExample.Theorems.ArtinianMarkedInfiniteThree

/-!
# A unique nonisolated singleton fibre

Retain a single point which is neither isolated nor closed. Optionally
retain all the isolated points as well. The first retained point is
fixed by every symmetry, and all point stabilizers are nontrivial.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X} {A : Prop} {u : X}

/-- A prescribed ordinary point, optionally joined by all isolated points. -/
@[expose] def middleMarks (u : X) (A : Prop) (x : X) : Prop :=
  x = u ∨ (A ∧ IsOpen ({x} : Set X))

/-- Consequences of a single nonisolated singleton fibre. -/
structure MiddleTests (Y : Type u) [TopologicalSpace Y] (A : Prop) : Prop where
  /-- Isolated points can be prescribed. -/
  isolated : HasIsolatedPoint Y ↔ A
  /-- No closed points are retained. -/
  closed : ¬HasClosedPoint Y
  /-- The nonisolated singleton is fixed by all homeomorphisms. -/
  fixed : HomeomorphismFixedPointProperty Y
  /-- There are enough enlarged fibres to supply transpositions. -/
  stabilizers : ∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y

variable [ArtinianSpace X]

/-- The prescribed points form a finite set. -/
theorem middle_finite (u : X) (A : Prop) : {x | middleMarks u A x}.Finite := by
  apply ((finite_ends X).insert u).subset
  rintro x (hx | hx)
  · exact Or.inl hx
  exact Or.inr (Or.inl hx.2)

variable [T0Space X] [Infinite X] [PreconnectedSpace X]

/-- A homeomorphism preserving fibre sizes fixes the nonisolated singleton. -/
theorem middle_tests (h : IndiscreteFibres m p) (hu : ¬IsOpen ({u} : Set X))
    (hu' : ¬IsClosed ({u} : Set X)) (hs : ∀ x, m x = 1 ↔ middleMarks u A x) :
    MiddleTests Y A := by
  have hm := (hs u).mpr (Or.inl rfl)
  have hf := middle_finite u A
  obtain ⟨v, hv⟩ := hf.exists_notMem
  obtain ⟨w, hw⟩ := (hf.insert v).exists_notMem
  refine ⟨?_, ?_, h.hfpp_iff.mpr ?_,
    two_nontrivial h (mt (hs v).mp hv) (mt (hs w).mp (fun h ↦ hw (Or.inr h)))
      (fun he ↦ hw (Or.inl he))⟩
  · rw [h.endpoints.1]
    obtain ⟨a, ha, -⟩ := isolated u
    refine ⟨?_, fun h ↦ ⟨a, ha, (hs a).mpr (Or.inr ⟨h, ha⟩)⟩⟩
    rintro ⟨x, hx, hm'⟩
    exact ((hs x).mp hm').elim (fun he ↦ (hu (he ▸ hx)).elim) And.left
  · intro h'
    obtain ⟨x, hx, hm'⟩ := h.endpoints.2.mp h'
    exact ((hs x).mp hm').elim (fun he ↦ hu' (he ▸ hx)) (fun h ↦ no_clopen x ⟨hx, h.2⟩)
  intro e he
  have h' := (hs _).mp ((he u).symm.trans hm)
  exact ⟨u, h'.resolve_right (fun h ↦ hu ((endpoint_image e u).1.mp h.2)), hm⟩

end TopologyByExample.MarkedFibres.InfiniteBase
