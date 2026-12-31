/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceChange

/-!
# Surface atlases on neighbourhoods

An atlas need not cover the whole space. Its domain is open, and a
new chart is compatible there wherever it is compatible with one of
the given charts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.FixedPointIndex.Surface

/-- A family of plane charts whose changes are regular on their overlaps. -/
structure Atlas (X : Type*) [TopologicalSpace X] where
  /-- The family of coordinate charts. -/
  charts : Set (Chart X)
  /-- The changes of coordinates are regular. -/
  fits : ∀ e ∈ charts, ∀ f ∈ charts, ∀ x, x ∈ e.source → x ∈ f.source → Fits e f x

variable {X : Type*} [TopologicalSpace X]

namespace Atlas

/-- The open part of the space covered by an atlas. -/
def domain (A : Atlas X) : Set X := {x | ∃ e ∈ A.charts, x ∈ e.source}

/-- A chart is compatible with the atlas near this point. -/
def admits (A : Atlas X) (f : Chart X) : Set X :=
  {x | ∃ e ∈ A.charts, Fits e f x}

variable {A : Atlas X} {x : X} {e f g : Chart X}

theorem open_domain (A : Atlas X) : IsOpen A.domain := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro x ⟨e, he, hx⟩
  filter_upwards [e.open_source.mem_nhds hx] with y hy
  exact ⟨e, he, hy⟩

theorem open_admits (A : Atlas X) (f : Chart X) : IsOpen (A.admits f) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro x ⟨e, he, hx⟩
  filter_upwards [hx.eventually] with y hy
  exact ⟨e, he, hy⟩

theorem mem_admits (he : e ∈ A.charts) (hx : x ∈ e.source) : x ∈ A.admits e :=
  ⟨e, he, Fits.refl hx⟩

theorem admits_domain (h : x ∈ A.admits e) : x ∈ A.domain := by
  obtain ⟨f, hf, hx⟩ := h
  exact ⟨f, hf, hx.left⟩

theorem admits_source (h : x ∈ A.admits e) : x ∈ e.source := by
  obtain ⟨_, _, hx⟩ := h
  exact hx.right

theorem fits_admitted (he : x ∈ A.admits e) (hf : x ∈ A.admits f) : Fits e f x := by
  obtain ⟨a, ha, h⟩ := he
  obtain ⟨b, hb, k⟩ := hf
  exact h.symm.trans ((A.fits a ha b hb x h.left k.left).trans k)

theorem admits_trans (he : x ∈ A.admits e) (hf : Fits e f x) : x ∈ A.admits f := by
  obtain ⟨a, ha, h⟩ := he
  exact ⟨a, ha, h.trans hf⟩

end Atlas

/-- Existence of a compatible atlas on a neighbourhood of a set. -/
def Smoothed (K : Set X) : Prop := ∃ A : Atlas X, K ⊆ A.domain

theorem smoothed_empty : Smoothed (∅ : Set X) :=
  ⟨⟨∅, fun _ h ↦ h.elim⟩, empty_subset _⟩

end TopologyByExample.FixedPointIndex.Surface
