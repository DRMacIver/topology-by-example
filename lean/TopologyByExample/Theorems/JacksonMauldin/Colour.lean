/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JacksonMauldin.Rectangle

/-!
# Reading a separation on the solid bands

A continuous two-coloring of the union after deletion is constant on
each band. The first band of a child gap touches its upper neighbor in
an interval, and a filled gap touches both of its neighbors in intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

open DescriptiveSetTheory

/-- Band colors induced by a continuous two-coloring after deletion
of a closed totally disconnected subset of the plane. -/
structure Colouring (z : Cantor) (D : Set Plane) (f : Plane → Bool) where
  /-- The set removed is closed. -/
  closed : IsClosed D
  /-- The set removed contains no nontrivial continuum. -/
  thin : IsTotallyDisconnected D
  /-- A continuous coloring of the remainder. -/
  cont : ContinuousOn f (blocks z \ D)
  /-- The color of each band. -/
  code : Word → ℕ → Bool
  /-- The color agrees with the coloring on the remaining part of the band. -/
  on_band : ∀ u i p, p ∈ band u i → p ∉ D → f p = code u i

variable {z : Cantor} {D : Set Plane} {f : Plane → Bool}

theorem exists_colouring (hd : IsClosed D) (ht : IsTotallyDisconnected D)
    (hf : ContinuousOn f (blocks z \ D)) : Nonempty (Colouring z D f) := by
  choose a ha using fun u i ↦
    (show (band u i \ D).Nonempty from rect_nonempty ht _ _)
  refine ⟨⟨hd, ht, hf, fun u i ↦ f (a u i), fun u i p hp hp' ↦ ?_⟩⟩
  have hc : IsPreconnected (band u i \ D) := rect_preconnected hd ht _ _
  exact hc.constant (hf.mono (sdiff_subset_sdiff (band_in z u i) Subset.rfl))
    ⟨hp, hp'⟩ (ha u i)

namespace Colouring

variable (c : Colouring z D f)

theorem on_block {u : Word} {i : ℕ} (h : ¬ tree z (u ++ [i])) {p : Plane}
    (hp : p ∈ block u i) (hp' : p ∉ D) : f p = c.code u i := by
  let y := ((gap u).child i).hi
  obtain ⟨x, hx, hx'⟩ := horizontal_point c.thin u.length y
  have hc : IsPreconnected (block u i \ D) := rect_preconnected c.closed c.thin _ _
  have ht : (x, y) ∈ block u i := ⟨hx, ((gap u).child i).lt.le, le_rfl⟩
  have hb : (x, y) ∈ band u i := ⟨hx, le_rfl, ((gap u).solid i).lt.le⟩
  exact (hc.constant (c.cont.mono (sdiff_subset_sdiff (block_in h) Subset.rfl))
    ⟨hp, hp'⟩ ⟨ht, hx'⟩).trans (c.on_band _ _ _ hb hx')

theorem missing {u : Word} {i : ℕ} (h : ¬ tree z (u ++ [i])) :
    c.code u i = c.code u (i + 1) := by
  let y := ((gap u).child i).lo
  obtain ⟨x, hx, hx'⟩ := horizontal_point c.thin u.length y
  have ht : (x, y) ∈ block u i := ⟨hx, le_rfl, ((gap u).child i).lt.le⟩
  have hb : (x, y) ∈ band u (i + 1) := ⟨hx, ((gap u).solid (i + 1)).lt.le, le_rfl⟩
  exact (c.on_block h ht hx').symm.trans (c.on_band _ _ _ hb hx')

theorem edge_weaken {u : Word} {i : ℕ} {x : ℝ}
    (hx : x ∈ Icc (edge (u ++ [i]).length) 1) : x ∈ Icc (edge u.length) 1 :=
  ⟨(edge_mono.monotone (by simp)).trans hx.1, hx.2⟩

theorem first (u : Word) (i : ℕ) : c.code (u ++ [i]) 0 = c.code u i := by
  let y := ((gap u).child i).hi
  obtain ⟨x, hx, hx'⟩ := horizontal_point c.thin (u ++ [i]).length y
  have hp : (x, y) ∈ band u i := ⟨edge_weaken hx, le_rfl, ((gap u).solid i).lt.le⟩
  have he : y = ((gap (u ++ [i])).solid 0).hi := by simp [y, Band.solid]
  have hq : (x, y) ∈ band (u ++ [i]) 0 := by
    refine ⟨hx, ?_, ?_⟩
    · exact ((gap (u ++ [i])).solid 0).lt.le.trans_eq he.symm
    · exact he.le
  exact (c.on_band _ _ _ hq hx').symm.trans (c.on_band _ _ _ hp hx')

end Colouring

end TopologyByExample.JacksonMauldin
