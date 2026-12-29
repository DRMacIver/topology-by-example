/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Incidence
public import TopologyByExample.Theorems.FixedPointSweep.Collar
public import TopologyByExample.Theorems.FixedPointSweep.BoundaryRay

/-!
# Passing between incidence coordinates and radial collars

At the inner rectangle the dual coordinate can be the centre.
Otherwise the last step in a flag projects the incidence pair
to another incidence pair in a proper face.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Tiling

variable {m : ℕ} {P : Tiling m} {A B C : Panel m} {x : V m}

variable {y z : V m} {t : ℝ}

theorem mix_onto {B : Panel m} {t : ℝ} {y : V m} (hb : B ∈ P.faces) (ht : t ∈ Ioo (0 : ℝ) 1)
    (hy : y ∈ B.region) : ∃ x z, (x, z) ∈ P.incidence ∧ mix t x z = y := by
  rcases Panel.collar hy ht.1 with ⟨x, hx, e⟩ | ⟨r, hr, p, hp, hn, e⟩
  · exact ⟨_, _, (Flag.point hb).incidence hx, e⟩
  obtain ⟨C, hc, he⟩ := P.cover p (P.bound hb hp)
  have hs := P.touch hc hb he hp
  have hne : C ≠ B := fun h ↦ hn (h ▸ he)
  have ht' := collar_ratio ht.1 hr
  obtain ⟨x, w, hw, h⟩ := mix_onto hc ht' he.1
  obtain ⟨A, hf, hx⟩ := flag_end hw hc ht' (h.symm ▸ he.1)
  have hd := collar_weight ht.2 hr
  refine ⟨_, _, (hf.step hb hs hne ⟨hd.1.le, hd.2⟩).incidence hx, ?_⟩
  rw [mix_collar ht hr, h, e]
termination_by B.dim
decreasing_by exact (proper hc hb hs hne).1

theorem mix_split (h : (x, z) ∈ P.incidence) (hb : B ∈ P.faces)
    (ht : t ∈ Ioo (0 : ℝ) 1) (hy : mix t x z ∈ B.region) (hn : z ≠ B.ctr) :
    ∃ C ∈ P.smaller B, ∃ w, (x, w) ∈ P.incidence ∧
      ∃ r ∈ Ioc t 1, mix (t / r) x w ∈ C.region ∧
        z = mix (collarWeight t r) w B.ctr := by
  obtain ⟨A, hf, hx⟩ := flag_end h hb ht hy
  cases hf with
  | point => exact (hn rfl).elim
  | @step C _ w s hw _ hs hne hd =>
    have hpos := hd.1.lt_of_ne (fun e ↦ hn (by rw [← e, mix_zero]))
    obtain ⟨r, hr, he⟩ := collar_param ht ⟨hpos, hd.2⟩
    have hc := collar_ratio ht.1 hr
    exact ⟨C, ⟨hw.last, hs, hne⟩, w, hw.incidence hx, r, hr,
      Panel.mix_mem ⟨hc.1.le, hc.2.le⟩ (hw.sub hx) hw.mem, by rw [he]⟩

end Tiling

end TopologyByExample.FixedPointIndex.Sweep
