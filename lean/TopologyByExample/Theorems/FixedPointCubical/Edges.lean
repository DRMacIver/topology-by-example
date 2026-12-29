/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.AtRay

/-!
# Edges and their degrees in the assembled wall

A marked edge is equivalent to a positive ray in the figure at its
lower endpoint. Counting incident faces therefore reduces to the
ray degrees of that figure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Layout

open Function

variable {α : Type*} {m : Mesh α} {s : Steps α} {r : Figures α}
  {i j k : Axis} {x y : α} {d e : Dir}

open Steps

theorem name (h : Layout m s r) (hd : IsQuad d) (ht : r x d) :
    ∃ a : Chosen (marks r), s.represents x d a.val := by
  obtain ⟨k, b, rfl⟩ := hd
  exact ⟨⟨_, (h.panel _ _ _).mp ht⟩, _, _, rfl, rfl⟩

theorem incident (h : Layout m s r) {a : Chosen (marks r)}
    (he : s.onEdge (i, x) a.val) :
    ∃ d, Part (ray i true) d ∧ s.represents x d a.val ∧ r x d := by
  obtain ⟨d, hd, ha⟩ := he.quadrant h.fits (h.room (h.vertex he.left))
  exact ⟨d, hd, ha, (ha.mem h).mpr a.property⟩

theorem edge_iff (h : Layout m s r) : s.edges (marks r) i x ↔ r x (ray i true) := by
  constructor
  · intro he
    obtain ⟨a, ha⟩ := (Steps.edge_iff (e := (i, x))).mp he
    obtain ⟨_, hd, -, ht⟩ := h.incident ha
    exact h.part ht hd
  intro hr
  obtain ⟨d, hd, hp, ht⟩ := h.some_side ⟨_, _, rfl⟩ hr
  obtain ⟨a, ha⟩ := h.name hd ht
  exact (Steps.edge_iff (e := (i, x))).mpr
    ⟨a, ha.edge h.fits (h.near hr) (ray_part.mp hp)⟩

theorem thin (h : Layout m s r) : s.Thin (marks r) := by
  rintro a c b ⟨i, x⟩ ha hc hb hn
  obtain ⟨d, hd, hy, ht⟩ := h.incident ha
  obtain ⟨e, he, hz, ht'⟩ := h.incident hc
  obtain ⟨u, hu, hw, ht''⟩ := h.incident hb
  obtain ⟨f, g, p, hf, -, -, hfg⟩ := h.local_form x
  rw [hfg] at ht ht' ht''
  have hne : d ≠ e := fun h' ↦ hn (Subtype.ext (hy.unique (h'.symm ▸ hz)))
  have ht₁ : f.sector g (ray i true) d := ⟨hy.isQuad, hd, ht⟩
  rcases hf.thin ⟨_, _, rfl⟩ ht₁ ⟨hz.isQuad, he, ht'⟩ ⟨hw.isQuad, hu, ht''⟩ hne with rfl | rfl
  · exact .inl (Subtype.ext (hw.unique hy))
  exact .inr (Subtype.ext (hw.unique hz))

/-- Each positive ray has two incident quadrants. -/
def Closed (r : Figures α) : Prop :=
  ∀ ⦃x i⦄, r x (ray i true) → ∃ d e, d ≠ e ∧ IsQuad d ∧ Part (ray i true) d ∧ r x d ∧
    IsQuad e ∧ Part (ray i true) e ∧ r x e

theorem paired (h : Layout m s r) (hcl : Closed r) : s.Paired (marks r) := by
  rintro ⟨⟨i, x⟩, hx⟩
  have hv := h.edge_iff.mp hx
  obtain ⟨d, e, hn, hd, hd', hd'', he, he', he''⟩ := hcl hv
  obtain ⟨a, ha⟩ := h.name hd hd''
  obtain ⟨b, hb⟩ := h.name he he''
  have hr := h.near hv
  have hab : a ≠ b := fun hab ↦ hn (ha.direction (hab.symm ▸ hb) h.fits hr)
  have ha' := ha.edge h.fits hr (ray_part.mp hd')
  have hb' := hb.edge h.fits hr (ray_part.mp he')
  refine ⟨a, b, hab, fun c ↦ ⟨fun hc ↦ h.thin ha' hb' hc hab, ?_⟩⟩
  rintro (rfl | rfl)
  · exact ha'
  exact hb'

end TopologyByExample.FixedPointIndex.Cubical.Layout
