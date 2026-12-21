/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.LocallyConstant.Basic
import TopologyByExample.Theorems.LeafBundle017

/-!
# Interval motions preserving a step map

For a map locally constant off a finite set, interval motions supported in
the complementary intervals preserve the map. They suffice to reach a finite
set of representatives while fixing both endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology unitInterval

namespace TopologyByExample.EarringTorus

variable {X : Type} (a : I → X)

private theorem move_gap {l r t s : I} (ht : t ∈ Ioo l r) (hs : s ∈ Ioo l r)
    (ha : ∀ u ∈ Ioo l r, ∀ᶠ v in 𝓝 u, a v = a u) :
    ∃ e : I ≃ₜ I, e 0 = 0 ∧ e 1 = 1 ∧ (∀ u, a (e u) = a u) ∧ e t = s := by
  have hc : IsLocallyConstant (fun u : Ioo l r ↦ a u.val) := by
    apply (IsLocallyConstant.iff_eventually_eq _).mpr
    intro u
    exact continuous_subtypeVal.continuousAt.eventually (ha u.val u.property)
  have : PreconnectedSpace (Ioo l r) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioo
  obtain ⟨f, hf, hfix⟩ := HomeoGroups.move_in_interval
    (show t.val ∈ Ioo l.val r.val from ht) (show s.val ∈ Ioo l.val r.val from hs)
  have outside (z : ℝ) (hz : z ∉ unitInterval) : f z = z :=
    hfix z (fun h ↦ hz ⟨l.property.1.trans h.1.le, h.2.le.trans r.property.2⟩)
  have hmem (z : ℝ) : z ∈ unitInterval ↔ f z ∈ unitInterval := by
    by_cases hz : z ∈ unitInterval
    · refine iff_of_true hz ?_
      by_contra hn
      exact hn ((f.injective (outside _ hn)).symm ▸ hz)
    rw [outside z hz]
  let e : I ≃ₜ I := f.subtype hmem
  have hfixed (u : I) (hu : u ∉ Ioo l r) : e u = u := Subtype.ext (hfix _ hu)
  refine ⟨e, hfixed _ (fun h ↦ (not_lt_of_ge nonneg') h.1),
    hfixed _ (fun h ↦ (not_lt_of_ge le_one') h.2), fun u ↦ ?_, Subtype.ext hf⟩
  by_cases hu : u ∈ Ioo l r
  · have he : e u ∈ Ioo l r := by
      by_contra hn
      exact hn ((e.injective (hfixed _ hn)).symm ▸ hu)
    exact hc.apply_eq_of_preconnectedSpace ⟨_, he⟩ ⟨_, hu⟩
  rw [hfixed _ hu]

/-- Homeomorphisms fixing both endpoints and preserving a map locally constant
outside a finite set have only finitely many orbits on the interval. -/
theorem step_moves
    (ha : ∃ D : Set I, D.Finite ∧ ∀ t : I, t ∉ D → ∀ᶠ u in 𝓝 t, a u = a t) :
    ∃ S : Set I, S.Finite ∧ ∀ t : I, ∃ e : I ≃ₜ I, e 0 = 0 ∧ e 1 = 1 ∧
      (∀ u, a (e u) = a u) ∧ e t ∈ S := by
  obtain ⟨D, hD, hlc⟩ := ha
  let E := insert (0 : I) (insert 1 D)
  have hE : E.Finite := (hD.insert _).insert _
  have between (l r : I) : ∃ s : I, l < r → s ∈ Ioo l r := by
    by_cases h : l < r
    · obtain ⟨s, hs⟩ := exists_between h
      exact ⟨s, fun _ ↦ hs⟩
    exact ⟨l, fun hl ↦ (h hl).elim⟩
  choose m hm using between
  refine ⟨E ∪ image2 m E E, hE.union (Set.Finite.image2 m hE hE), fun t ↦ ?_⟩
  by_cases ht : t ∈ E
  · exact ⟨Homeomorph.refl _, rfl, rfl, fun _ ↦ rfl, Or.inl ht⟩
  have h0 : 0 < t := lt_of_le_of_ne nonneg' (fun h ↦ ht (h ▸ mem_insert _ _))
  have h1 : t < 1 := lt_of_le_of_ne le_one' (fun h ↦ ht (by simp [E, h]))
  obtain ⟨l, ⟨hl, hlt⟩, hmax⟩ := Set.exists_max_image (E ∩ Iio t) id (hE.inter_of_left _)
    ⟨0, mem_insert _ _, h0⟩
  obtain ⟨r, ⟨hr, htr⟩, hmin⟩ := Set.exists_min_image (E ∩ Ioi t) id (hE.inter_of_left _)
    ⟨1, by simp [E], h1⟩
  have gap (u : I) (hu : u ∈ Ioo l r) : u ∉ D := by
    intro hud
    have hue : u ∈ E := mem_insert_of_mem _ (mem_insert_of_mem _ hud)
    rcases lt_trichotomy u t with h | rfl | h
    · exact (not_lt_of_ge (hmax u ⟨hue, h⟩)) hu.1
    · exact ht hue
    exact (not_lt_of_ge (hmin u ⟨hue, h⟩)) hu.2
  obtain ⟨e, h0, h1, he, hem⟩ := move_gap a (show t ∈ Ioo l r from ⟨hlt, htr⟩)
    (hm l r (lt_trans hlt htr)) (fun u hu ↦ hlc u (gap u hu))
  exact ⟨e, h0, h1, he, Or.inr ⟨l, hl, r, hr, hem.symm⟩⟩

end TopologyByExample.EarringTorus
