/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Stubs
import Mathlib.Tactic.NormNum

/-!
# Traversing the singleton tiles

An arc through a leaf uses the two inner parts of its half blocks. The
neighbourhood at the centre itself will be prescribed by this arc.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Circles

variable {X : Type} {L : Set X} [Countable L] (i : L) (b : Bool)

/-- From one of the marks towards the centre. -/
def inward : Route (Carrier X L) :=
  stub (i, b) (Homeomorph.subLeft 1) (hub i.val) (ray_hub _ _)

@[simp] theorem inward_first : (inward i b).first = ray (i, b) 1 := by simp [inward]

@[simp] theorem inward_last : (inward i b).last = hub i.val := stub_last

theorem inward_from : (inward i b).fromFirst = (ports L).inner i b := by
  rw [inward, stub_from]
  change map (ray (i, b)) (map (fun t : ℝ ↦ 1 - t) (𝓝[≥] 0)) = _
  rw [flip_right, sub_zero]
  rfl

theorem inward_trace {y : Carrier X L} (hy : y ∈ (inward i b).track) :
    y = hub i.val ∨ ∃ s ∈ Ioc (0 : ℝ) 1, y = ray (i, b) s := by
  rcases stub_track.mp hy with he | ⟨t, ht, rfl⟩
  · exact Or.inl he
  exact Or.inr ⟨1 - t, ⟨sub_pos.mpr ht.2, sub_le_self _ ht.1⟩, rfl⟩

theorem inward_mem {y : Carrier X L} (hy : y ∈ (inward i b).track) : y ∈ cell L i.val := by
  rcases inward_trace i b hy with rfl | ⟨s, hs, rfl⟩
  · exact Or.inl rfl
  exact Or.inr ⟨i, rfl, b, Or.inl ⟨s, ⟨hs.1, hs.2.trans_lt (by norm_num)⟩, rfl⟩⟩

theorem inward_join : (inward i false).Joins (inward i true).back where
  eq := by simp
  common y hy hv := by
    rw [Route.back_track] at hv
    rw [inward_last]
    rcases inward_trace i false hy with h | ⟨s, hs, h⟩
    · exact h
    rcases inward_trace i true hv with k | ⟨t, ht, k⟩
    · exact k
    have he := (ray_eq (show s ∈ Ioo (0 : ℝ) 4 from ⟨hs.1, hs.2.trans_lt (by norm_num)⟩)
      ⟨ht.1, ht.2.trans_lt (by norm_num)⟩ (h.symm.trans k)).1
    cases he

theorem inward_port {c : Bool} {y : Carrier X L} (hy : y ∈ (inward i c).track)
    (hw : y ∈ (ports L).port i b) : y = ray (i, b) 1 := by
  rcases inward_trace i c hy with rfl | ⟨s, hs, rfl⟩
  · exact (hub_not_segment _ _ _ hw).elim
  change ray (i, c) s ∈ (segment (i, b) (Ico 1 4) : Set (Carrier X L)) at hw
  rcases hw with ⟨t, ht, h⟩ | ⟨-, j, h⟩
  · have he := ray_eq (show t ∈ Ioo (0 : ℝ) 4 from ⟨zero_lt_one.trans_le ht.1, ht.2⟩)
      ⟨hs.1, hs.2.trans_lt (by norm_num)⟩ h
    have ht' : t = 1 := (he.2.trans_le hs.2).antisymm ht.1
    subst t
    exact h.symm
  exact (ray_joint _ _ _ h).elim

/-- The basic tile at an isolated centre. -/
def seed : (ports L).Tile false {i.val} where
  path := Route.cat (inward_join i)
  source := i
  target := i
  source_mem := rfl
  target_mem := rfl
  support := by
    rw [Route.cat_track, Route.back_track]
    intro y hy
    apply (ports L).cell_subset (mem_singleton i.val)
    rcases hy with h | h <;> exact inward_mem i _ h
  covers x hx := by
    cases mem_singleton_iff.mp hx
    rw [Route.cat_track]
    exact Or.inl ⟨1, right_mem_Icc.mpr zero_le_one, inward_last _ _⟩
  first := by rw [Route.cat_first, inward_first]; rfl
  last := by rw [Route.cat_last, Route.back_last, inward_first]; rfl
  initial y hy hw := by
    rw [Route.cat_first, inward_first]
    rw [Route.cat_track, Route.back_track] at hy
    rcases hy with h | h <;> exact inward_port i _ h hw
  final y hy hw := by
    rw [Route.cat_last, Route.back_last, inward_first]
    rw [Route.cat_track, Route.back_track] at hy
    rcases hy with h | h <;> exact inward_port i _ h hw
  starts := by rw [Route.cat_fromFirst, inward_from]
  ends := by rw [Route.cat_toLast, Route.back_toLast, inward_from]; rfl

theorem seed_middle : (seed i).path.run (1 / 2) = hub i.val :=
  (Route.cat_middle (inward_join i)).trans (inward_last _ _)

theorem seed_follows (G : X → Filter (Carrier X L)) (t : ℝ)
    (ht : t ∈ Ioo (0 : ℝ) 1) (h : t ≠ 1 / 2) :
    map (seed i).path.run (𝓝 t) = atlas G ((seed i).path.run t) := by
  rcases h.lt_or_gt with hu | hu
  · exact (Route.concat_left (inward i false) (inward i true).back).follows
      (stub_follows G) ⟨ht.1, hu⟩
  exact (Route.concat_right (inward_join i)).follows (stub_follows G).back ⟨hu, ht.2⟩

end Circles

end TopologyByExample.HalfLineBridges
