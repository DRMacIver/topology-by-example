/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Trace
import Mathlib.Tactic.Linarith

/-!
# Reading the trace at an isolated centre

The neighbourhoods of an isolated centre are determined by the small
positive coordinates in its two half blocks. In particular, every point
at positive coordinate has a neighbourhood with closure missing all centres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

theorem inward_mem_iff {X : Type} {L : Set X} [Countable L] (i : L) (b : Bool)
    (W : Set (Carrier X L)) : W ∈ (inward i b).toLast ↔
    hub i.val ∈ W ∧ ∃ a : ℝ, 0 < a ∧ ∀ t ∈ Ioo 0 a, ray (i, b) t ∈ W := by
  rw [Route.toLast, mem_map, mem_nhdsLE_iff_exists_Icc_subset]
  constructor
  · rintro ⟨c, hc, h⟩
    have hz : (inward i b).last ∈ W := h (right_mem_Icc.mpr hc.le)
    rw [inward_last] at hz
    refine ⟨hz, 1 - c, sub_pos.mpr hc, fun t ht ↦ ?_⟩
    have hv : (inward i b).run (1 - t) ∈ W :=
      h ⟨by linarith [ht.2], by linarith [ht.1]⟩
    rw [inward, stub_run (by linarith [ht.1] : 1 - t < 1)] at hv
    change ray (i, b) (1 - (1 - t)) ∈ W at hv
    rwa [sub_sub_cancel] at hv
  rintro ⟨hz, a, ha, h⟩
  refine ⟨1 - a / 2, by linarith, fun t ht ↦ ?_⟩
  change (inward i b).run t ∈ W
  rcases ht.2.eq_or_lt with rfl | hl
  · change (inward i b).last ∈ W
    rwa [inward_last]
  rw [inward, stub_run hl]
  exact h (1 - t) ⟨sub_pos.mpr hl, by linarith [ht.1]⟩

variable {X : Type} (T : Layout X) [Countable T.leaf]

theorem leaf_mem (i : T.leaf) (W : Set (Space T)) :
    W ∈ 𝓝 (embed T i.val) ↔ embed T i.val ∈ W ∧
      ∀ b : Bool, ∃ a : ℝ, 0 < a ∧ ∀ t ∈ Ioo 0 a, blocks T (block (i, b) t) ∈ W := by
  rw [nhds_eq]
  let U : Set (Carrier X T.leaf) := W
  change U ∈ (supply T).atCentre i.val ↔ _
  rw [Supply.atCentre, (supply T).tiles_leaf i.property]
  change U ∈ map (Route.cat (inward_join i)).run (𝓝 (1 / 2)) ↔ _
  rw [Route.cat_filter, Route.back_fromFirst, mem_sup, inward_mem_iff, inward_mem_iff]
  exact ⟨fun ⟨⟨hz, h⟩, _, h'⟩ ↦ ⟨hz, fun b ↦ by cases b <;> assumption⟩,
    fun ⟨hz, h⟩ ↦ ⟨⟨hz, h false⟩, hz, h true⟩⟩

variable [TopologicalSpace X] [T1Space X]

theorem touches (h : Realizes T) {E : Set X} (he : E.Finite) {U : Set (Space T)}
    (hu : ∀ y ∈ U, ∀ x, y ∈ cell T.leaf x → x ∈ E) : embed T ⁻¹' closure U ⊆ E := by
  intro x hx
  by_contra hn
  have hm := region_nhds T h (he.isClosed.isOpen_compl.mem_nhds hn)
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff_nhds.mp hx _ hm
  obtain ⟨z, hz, hz'⟩ := hy
  exact hz (hu y hy' z hz')

theorem away (h : Realizes T) (i : T.leaf) (b : Bool) {a : ℝ} (ha : 0 < a) (x : X) :
    embed T x ∉ closure ((blocks T ∘ block (i, b)) '' Ioo a 4) := by
  by_cases he : x = i.val
  · subst x
    have hm : ((blocks T ∘ block (i, b)) '' Ioo a 4)ᶜ ∈ 𝓝 (embed T i.val) := by
      rw [leaf_mem]
      refine ⟨?_, fun c ↦ ⟨a, ha, fun s hs ↦ ?_⟩⟩
      · rintro ⟨t, -, he⟩
        exact ray_hub i.val (i, b) t he
      rintro ⟨t, ht, he⟩
      have hs' : s ∈ Ioo (0 : ℝ) 4 := ⟨hs.1, hs.2.trans (ht.1.trans ht.2)⟩
      exact (hs.2.trans ht.1).ne (ray_eq (X := X) hs' ⟨ha.trans ht.1, ht.2⟩ he.symm).2
    intro hk
    obtain ⟨_, hu, hu'⟩ := mem_closure_iff_nhds.mp hk _ hm
    exact hu hu'
  intro hx
  refine he (touches T h (finite_singleton i.val) ?_ (show x ∈ embed T ⁻¹' closure
    ((blocks T ∘ block (i, b)) '' Ioo a 4) from hx))
  rintro _ ⟨t, ht, rfl⟩ z hz
  exact cell_eq hz (Or.inr ⟨i, rfl, b, Or.inl ⟨t, ⟨ha.trans ht.1, ht.2⟩, rfl⟩⟩)

end Bands

end TopologyByExample.HalfLineBridges
