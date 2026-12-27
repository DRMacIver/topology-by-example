/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerCells.Nerve

/-!
# Connecting anchors within a frame

Short spokes join different incident cubes of one box. Longer spokes join two boxes at
an edge midpoint. Together they connect all anchors of a given colour in a connected
cluster without entering any other box.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MengerCells

open MengerCurve

variable {n : ℕ} {s : Set (Vertex n)} {c : Bool} {x y z : MengerCurve}
    {u w : Grid} {v v' : Vertex n}

/-- Within the given frame, require the point to avoid every external box. -/
def inside (s : Set (Vertex n)) (c : Bool) : Set MengerCurve :=
  {x | x ∈ frame c ∧ ∀ v : Vertex n, x ∈ cell n v → v ∈ s}

/-- Every anchor of the cluster lies off the external boxes. -/
theorem anchor_inside (hv : v ∈ s) (h : Incident n u v.val) (c : Bool) :
    anchor h c ∈ inside s c := by
  refine ⟨spoke_frame _ _ _ _, fun w hw ↦ ?_⟩
  have he : w = v := Subtype.ext (spoke_unique h c 0 (inset_range c).2 hw)
  exact he.symm ▸ hv

/-- Connected by a compact connected subset of the given set. -/
def Reach (D : Set MengerCurve) (x y : MengerCurve) : Prop :=
  ∃ K : Set MengerCurve, IsCompact K ∧ IsPreconnected K ∧ K ⊆ D ∧ x ∈ K ∧ y ∈ K

namespace Reach

variable {D : Set MengerCurve}

/-- A point reaches itself in a singleton set. -/
theorem refl (hx : x ∈ D) : Reach D x x :=
  ⟨{x}, isCompact_singleton, isPreconnected_singleton, singleton_subset_iff.mpr hx, rfl, rfl⟩

/-- Reversing a connection. -/
theorem symm (h : Reach D x y) : Reach D y x := by
  obtain ⟨K, hk, hp, hs, hx, hy⟩ := h
  exact ⟨K, hk, hp, hs, hy, hx⟩

/-- Concatenating connections. -/
theorem trans (h : Reach D x y) (h' : Reach D y z) : Reach D x z := by
  obtain ⟨K, hk, hp, hs, hx, hy⟩ := h
  obtain ⟨L, hl, hq, ht, hy', hz⟩ := h'
  exact ⟨K ∪ L, hk.union hl, hp.union' ⟨y, hy, hy'⟩ hq, union_subset hs ht, Or.inl hx, Or.inr hz⟩

end Reach

private theorem interval (a b : Radius) : IsCompact (Icc a b) ∧ IsPreconnected (Icc a b) := by
  let f (r : Icc a.val b.val) : Radius :=
    ⟨r.val, a.property.1.trans r.property.1, r.property.2.trans b.property.2⟩
  have hf : Continuous f := continuous_subtypeVal.subtype_mk _
  have he : Icc a b = f '' univ := by
    ext r
    constructor
    · intro hr
      exact ⟨⟨r.val, hr⟩, trivial, rfl⟩
    · rintro ⟨p, _, rfl⟩
      exact p.property
  have : PreconnectedSpace (Icc a.val b.val) := Subtype.preconnectedSpace isPreconnected_Icc
  rw [he]
  exact ⟨isCompact_univ.image hf, isPreconnected_univ.image _ hf.continuousOn⟩

private theorem short (hv : v ∈ s) (h : Incident n u v.val) (c : Bool) (i : Fin 3) :
    Reach (inside s c) (anchor h c) (spoke h c i low) := by
  have hco := continuous_spoke h c i
  have hle : low ≤ offset c := (inset_range c).1
  refine ⟨spoke h c i '' Icc low (offset c), (interval _ _).1.image hco,
    (interval _ _).2.image _ hco.continuousOn, ?_,
    ⟨_, right_mem_Icc.mpr hle, spoke_offset _ _ _⟩,
    ⟨_, left_mem_Icc.mpr hle, rfl⟩⟩
  rintro _ ⟨r, hr, rfl⟩
  refine ⟨spoke_frame _ _ _ _, fun w hw ↦ ?_⟩
  have hr' : r.val < 1 / 2 := lt_of_le_of_lt (show r.val ≤ inset c from hr.2) (inset_range c).2
  have he : w = v := Subtype.ext (spoke_unique h c i hr' hw)
  exact he.symm ▸ hv

private theorem long (hv : v ∈ s) (hv' : v' ∈ s) (hne : v ≠ v')
    (h : Incident n u v.val) (h' : Incident n u v'.val) (c : Bool)
    {i : Fin 3} (ha : Along i v.val v'.val) :
    Reach (inside s c) (anchor h c) (spoke h c i high) := by
  have hco := continuous_spoke h c i
  have hle : offset c ≤ high := (inset_range c).2.le
  refine ⟨spoke h c i '' Icc (offset c) high, (interval _ _).1.image hco,
    (interval _ _).2.image _ hco.continuousOn, ?_,
    ⟨_, left_mem_Icc.mpr hle, spoke_offset _ _ _⟩,
    ⟨_, right_mem_Icc.mpr hle, rfl⟩⟩
  rintro _ ⟨r, _, rfl⟩
  refine ⟨spoke_frame _ _ _ _, fun w hw ↦ ?_⟩
  rcases r.property.2.lt_or_eq with hlt | he
  · have he' : w = v := Subtype.ext (spoke_unique h c i hlt hw)
    exact he'.symm ▸ hv
  · have he' : r = high := Subtype.ext he
    subst r
    have hh := corner_contact h h' ha c
    exact (cell_order hh.1 hh.2 hw hne).elim (fun h ↦ h.symm ▸ hv) (fun h ↦ h.symm ▸ hv')

/-- Changing the incident cube at one vertex preserves connection through the frame. -/
theorem reach_box (hv : v ∈ s) (h : Incident n u v.val) (h' : Incident n w v.val) (c : Bool) :
    Reach (inside s c) (anchor h c) (anchor h' c) := by
  let P (z : Grid) := ∀ hz : Incident n z v.val, Reach (inside s c) (anchor h c) (anchor hz c)
  have hp : P u := fun _ ↦ Reach.refl (anchor_inside hv h c)
  suffices P w from this h'
  refine incident_propagation v.val P ?_ h h' hp
  intro a b ha hb i hi hpa _
  have he := (hpa ha).trans (short hv ha c i)
  rw [spoke_face ha hb c hi] at he
  exact he.trans (short hv hb c i).symm

/-- Crossing an edge of the nerve preserves connection through the frame. -/
theorem reach_edge (hv : v ∈ s) (hv' : v' ∈ s) (he : (net n).edge v v')
    (h : Incident n u v.val) (h' : Incident n w v'.val) (c : Bool) :
    Reach (inside s c) (anchor h c) (anchor h' c) := by
  by_cases hn : v = v'
  · subst v'
    exact reach_box hv h h' c
  obtain ⟨a, i, ha, hb, hi⟩ := edge_cube he hn
  have h₁ := (reach_box hv h ha c).trans (long hv hv' hn ha hb c hi)
  have h₂ := long hv' hv (Ne.symm hn) hb ha c (i := i) fun j hj ↦ (hi j hj).symm
  rw [spoke_midpoint ha hb c hi] at h₁
  exact (h₁.trans h₂.symm).trans (reach_box hv' hb h' c)

/-- In a connected cluster all anchors of one colour can be joined without using any
external cells. -/
theorem reach_cluster (hs : (net n).Linked s) (hv : v ∈ s) (hv' : v' ∈ s)
    (h : Incident n u v.val) (h' : Incident n w v'.val) (c : Bool) :
    Reach (inside s c) (anchor h c) (anchor h' c) := by
  let P (z : Vertex n) := ∀ (a : Grid) (ha : Incident n a z.val),
    Reach (inside s c) (anchor h c) (anchor ha c)
  have hp : P v := fun _ ha ↦ reach_box hv h ha c
  suffices P v' from this w h'
  refine hs P ?_ _ hv _ hv' hp
  intro a ha b hb he hpa z hz
  obtain ⟨d, hd⟩ := a.property
  exact (hpa d hd).trans (reach_edge ha hb he hd hz c)

end TopologyByExample.MengerCells
