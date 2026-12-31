/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Expansion
public import TopologyByExample.Theorems.FixedPointCubical.Cut

/-!
# Local figures pasted across lattice edges

Each figure records the directions belonging to a wall near one
vertex. The two endpoints of an edge see the same incident cells
after the sign along the edge is reversed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Function

/-- Local membership at every vertex in every direction. -/
abbrev Figures (α : Type*) := α → Dir → Prop

/-- A regular wall, possibly with boundary, specified on a mesh. -/
structure Layout {α : Type*} (m : Mesh α) (s : Steps α) (r : Figures α) : Prop where
  fits : m.Fits s
  local_form (x : α) : ∃ (f g : Mask) (p : Bits), f.Inc p ∧ g.Inc p ∧ f.apart g ∧
    r x = f.piece g
  room : ∀ ⦃x⦄, r x center → m.Room x
  cross : ∀ ⦃i x y⦄ ⦃d : Dir⦄, m.link i x y → d i = some true →
    (r x d ↔ r y (update d i (some false)))

namespace Layout

variable {α : Type*} {m : Mesh α} {s : Steps α} {r : Figures α}
  {i j k : Axis} {x y : α} {d e : Dir}

/-- Faces marked by looking in both positive directions. -/
def marks (r : Figures α) : Marks α := fun i x ↦ r x (plane i)

theorem part (h : Layout m s r) (he : r x e) (hd : Part d e) : r x d := by
  obtain ⟨f, g, -, -, -, -, ht⟩ := h.local_form x
  rw [ht] at he ⊢
  exact Mask.piece.part he hd

theorem here (h : Layout m s r) (he : r x e) : r x center := h.part he (center_part _)

theorem near (h : Layout m s r) (he : r x e) : m.Room x := h.room (h.here he)

theorem no_full (h : Layout m s r) (x : α) (p : Bits) : ¬r x (full p) := by
  obtain ⟨f, g, -, -, -, -, ht⟩ := h.local_form x
  rw [ht]
  exact fun hx ↦ Mask.no_wall_full hx.1

theorem some_quad (h : Layout m s r) (hx : r x center) : ∃ d, IsQuad d ∧ r x d := by
  obtain ⟨f, g, -, -, -, ha, ht⟩ := h.local_form x
  rw [ht] at hx ⊢
  exact Mask.piece.sector hx ha

theorem some_side (h : Layout m s r) (hd : IsRay d) (hx : r x d) :
    ∃ e, IsQuad e ∧ Part d e ∧ r x e := by
  obtain ⟨f, g, p, hf, hg, ha, ht⟩ := h.local_form x
  rw [ht] at hx ⊢
  exact hf.sector_ray hg ha hd hx

theorem positive (h : Layout m s r) (hi : d i = some true) :
    r x d ↔ r (s i x) (update d i (some false)) := by
  constructor
  · intro he
    exact (h.cross (h.fits.forward (h.near he) i) hi).mp he
  intro he
  have hl := h.fits.back (h.near he) i
  rw [Steps.back_forward] at hl
  exact (h.cross hl hi).mpr he

theorem negative (h : Layout m s r) (hi : d i = some false) :
    r x d ↔ r (s⁻¹ i x) (update d i (some true)) := by
  have he := h.positive (x := s⁻¹ i x) (d := update d i (some true)) (update_self ..)
  rw [Steps.forward_back, update_idem, ← hi, update_eq_self] at he
  exact he.symm

theorem genuine (h : Layout m s r) : s.Genuine (marks r) := by
  refine ⟨fun i x hx j _ ↦ ?_, fun i x hx ↦ h.fits.commute (h.near hx) _ _⟩
  have ht := congrFun (h.fits.forward (h.near hx) j).2 j
  rw [Pi.add_apply, basis_self] at ht
  intro he
  rw [he] at ht
  omega

end Layout

end TopologyByExample.FixedPointIndex.Cubical
