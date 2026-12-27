/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinInterpolation
public import TopologyByExample.Spaces.VerticalBernsteinReduced

/-!
# Realizing generic choices at free edges

Use one open neighbourhood of the generator while adding finitely many requirements to its table.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

variable {m : Mode} {T : Table} {U : Set Motion} {f : Motion} {x : V} {b : Bool}

/-- Conditions on a center and a table within an open parameter set. -/
structure Room (m : Mode) (T : Table) (U : Set Motion) (f : Motion) : Prop where
  /-- Prescribed parameter space. -/
  ok : f ∈ m.permits
  /-- Current matches. -/
  fits : Fits f T
  /-- The open parameter restriction. -/
  openU : IsOpen U
  /-- Current membership. -/
  mem : f ∈ U

open Classical in
theorem Room.place (h : Room m T U f) (hx : x ∉ used T b) {P : V → Prop}
    (hp : ∀ᶠ y in (m.region (act b f x)).generic, P y) :
    ∃ (y : V) (g : Motion), P y ∧ Room m (insert (edge b x y) T) U g := by
  have hi := Mode.interpolate h.ok h.fits (h.openU.mem_nhds h.mem) hx
  obtain ⟨y, hh, hy, he⟩ := Region.realize hp (m.self_mem _) hi
  obtain ⟨g, hgu, hgm, hgt, hxy⟩ := hh hy
  exact ⟨y, g, he, hgm, fits_insert.mpr ⟨hxy, hgt⟩, h.openU, hgu⟩

/-- A terminal value meeting the prescribed condition and frozen by a finite table. -/
def Freeze (m : Mode) (T : Table) (U : Set Motion) (p : Motion → V) (P : V → Prop) : Prop :=
  ∃ W ⊇ T, ∃ g, Room m W U g ∧ ∃ y, P y ∧ ∀ h, Fits h W → p h = y

theorem Room.freeze (h : Room m T U f) {P : V → Prop} (hx : P x) :
    Freeze m T U (fun _ ↦ x) P :=
  ⟨T, Finset.Subset.refl _, f, h, x, hx, fun _ _ ↦ rfl⟩

theorem Freeze.relax {W : Table} {P : V → Prop} {p q : Motion → V}
    (h : Freeze m W U p P) (ht : T ⊆ W) (he : ∀ g, Fits g W → q g = p g) :
    Freeze m T U q P := by
  obtain ⟨Z, hZ, f, hr, y, hy, hg⟩ := h
  exact ⟨Z, ht.trans hZ, f, hr, y, hy, fun g hf ↦
    (he g (fun _ hp ↦ hf _ (hZ hp))).trans (hg _ hf)⟩

end TopologyByExample.VerticalBernstein
