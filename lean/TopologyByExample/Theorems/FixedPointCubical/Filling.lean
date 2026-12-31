/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Foot
public import TopologyByExample.Theorems.FixedPointCubical.Layout

/-!
# The mask criterion for the boundary of a solid

An increasing mask has a preferred occupied cube whenever any cube is
present. Changing one coordinate towards that cube preserves occupancy,
as required by cubical boundary duality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mesh

open Function

variable {α : Type*} {m : Mesh α} {x y z v w : α} {u : Site}
  {s : Steps α} {i j : Axis} {p b : Bits} {k : α → Prop} {q : α → Mask}

/-- Occupancy of the cubes is described by the masks at their vertices. -/
structure Filling (m : Mesh α) (k : α → Prop) (q : α → Mask) : Prop where
  cubes ⦃x v : α⦄ : m.corner x v → (k x ↔ q v (facing (m.pos x) (m.pos v)))
  room ⦃v : α⦄ ⦃b : Bits⦄ : q v b → m.Room v
  inc (v : α) : ∃ p : Bits, (q v).Inc p

namespace Filling

theorem here (h : m.Filling k q) (x : α) : k x ↔ q x plus := by
  simpa using h.cubes (m.corner_self x)

theorem thick (h : m.Filling k q) : m.Thick k :=
  fun _ hx ↦ h.room ((h.here _).mp hx)

theorem rooted (h : m.Filling k q) : m.Rooted k := by
  rintro v ⟨x, hx, hcx⟩
  obtain ⟨p, hp⟩ := h.inc v
  have hb := (h.cubes hcx).mp hx
  have hv := h.room hb
  obtain ⟨o, ho, he⟩ := hv.foot p
  have hko : k o := (h.cubes ho).mpr (he.symm ▸ hp.all hb fun _ ↦ Or.inr rfl)
  refine ⟨o, ⟨hko, ho⟩, fun _ _ ha hb' ↦ corner.common (m := m) ha.2 hb'.2,
    fun y hy i ↦ ?_⟩
  obtain ⟨z, hz, hz'⟩ := hv.foot (update (facing (m.pos y) (m.pos v)) i (p i))
  have hkz : k z := (h.cubes hz).mpr (hz'.symm ▸ hp ((h.cubes hy.2).mp hy.1) i)
  exact ⟨z, ⟨hkz, hz⟩, hy.2.update_rev ho hz (i := i) (by rwa [he])⟩

private theorem plane_iff {f : Mask} (h : f.Inc p) (i : Axis) :
    f.wall (plane i) ↔
      (f plus ∨ f (update plus i false)) ∧ ¬(f plus ∧ f (update plus i false)) := by
  have he : update plus i true = plus := update_eq_self ..
  rw [plane, h.quad_test, neg_apply]
  cases h' : p i
  · have hu : f plus → f (update plus i false) := fun hb ↦ h' ▸ h hb i
    simp only [Bool.not_false, he]
    tauto
  have hu : f (update plus i false) → f plus := by
    intro hb
    have hh := h hb i
    rwa [h', update_idem, he] at hh
  simp only [Bool.not_true, he]
  tauto

theorem front (h : m.Filling k q) (hf : m.Fits s) :
    s.front k = Layout.marks (fun v ↦ (q v).wall) := by
  funext i v
  obtain ⟨_, hp⟩ := h.inc v
  rw [Layout.marks, plane_iff hp, Steps.front, Steps.faces, Steps.inner, h.here v]
  by_cases hv : m.Room v
  · have hb := hf.back hv i
    rw [h.cubes hb.corner, hb.facing]
  have hk : ¬k (s⁻¹ i v) := by
    intro he
    have hb := hf.forward (h.thick he) i
    rw [Steps.forward_back] at hb
    exact hv (h.room ((h.cubes hb.corner).mp he))
  have he : ¬q v (update plus i false) := fun hb ↦ hv (h.room hb)
  simp only [hk, he]

end Filling

end TopologyByExample.FixedPointIndex.Cubical.Mesh
