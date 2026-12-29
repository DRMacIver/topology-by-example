/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Side

/-!
# How signs determine the local mask

The active axes suffice to test a mask. Two masks on disjoint
coordinates can be given the same preferred signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mask

open Function

variable {f g : Mask} {p b c : Bits} {d e : Dir} {i j k : Axis}

theorem agrees (h : ∀ i, f.uses i → b i = c i) : f b ↔ f c := by
  have step (x : Bits) (i : Axis) (hi : x i = b i) : f (update x i (c i)) ↔ f x := by
    by_cases hu : f.uses i
    · rw [← h i hu, ← hi, update_eq_self]
    exact ignore hu ..
  have hc : update (update (update b 0 (c 0)) 1 (c 1)) 2 (c 2) = c := by
    ext i
    fin_cases i <;> simp
  rw [← hc]
  exact ((step _ 2 (by simp)).trans ((step _ 1 (by simp)).trans (step _ 0 rfl))).symm

theorem meets_congr (h : ∀ i, f.uses i → d i = e i) : f.meets d ↔ f.meets e := by
  have aux (u v : Dir) (he : ∀ i, f.uses i → u i = v i) (hu : f.meets u) : f.meets v := by
    obtain ⟨a, ha, ht⟩ := hu
    refine ⟨_, part_fill _ a, (agrees ?_).mp ht⟩
    intro i hi
    have he' := congrFun (fill_part ha) i
    rw [fill, he i hi] at he'
    exact he'.symm
  exact ⟨aux d e h, aux e d (fun i hi ↦ (h i hi).symm)⟩

theorem wall_congr (h : ∀ i, f.uses i → d i = e i) : f.wall d ↔ f.wall e :=
  and_congr (meets_congr h) (meets_congr fun i hi ↦ h i (opp_uses.mp hi))

theorem wall.free (h : f.wall d) : ∃ i, f.uses i ∧ d i = none := by
  obtain ⟨⟨a, ha, ht⟩, b, hb, h'⟩ := h
  by_contra! hv
  apply h'
  apply (agrees _).mp ht
  intro i hi
  cases he : d i with
  | none => exact (hv i hi he).elim
  | some t => exact (ha.at_full he).trans (hb.at_full he).symm

theorem apart.align (hh : f.apart g) (hf : f.Inc p) (hg : g.Inc b) :
    ∃ c, f.Inc c ∧ g.Inc c := by
  classical
  let c : Bits := fun i ↦ if f.uses i then p i else b i
  exact ⟨c, hf.change fun _ h ↦ ite_eq_left h, hg.change fun _ h ↦ ite_eq_right (hh.symm h)⟩

theorem uses.sign (hi : f.uses i) (hf : f.Inc p) (hg : f.Inc b) : p i = b i := by
  obtain ⟨c, t, hc, hn⟩ := hi
  have hne : p i ≠ t := by intro he; exact hn (he ▸ hf hc i)
  have hne' : b i ≠ t := by intro he; exact hn (he ▸ hg hc i)
  exact (either_sign (p i) t).resolve_left hne |>.trans
    ((either_sign (b i) t).resolve_left hne').symm

theorem wall.of_uses (hi : f.uses i) : f.wall center := by
  obtain ⟨b, t, hb, ht⟩ := hi
  exact ⟨⟨_, center_part _, hb⟩, ⟨_, center_part _, ht⟩⟩

theorem apart.opp_left (h : f.apart g) : f.opp.apart g := fun _ hu ↦ h (opp_uses.mp hu)

theorem apart.opp_right (h : f.apart g) : f.apart g.opp := h.symm.opp_left.symm

/-- The entire solid. -/
def all : Mask := fun _ ↦ True

theorem inc_all (p : Bits) : all.Inc p := fun _ _ _ ↦ trivial

theorem meets_all (d : Dir) : all.meets d := ⟨_, part_fill _ (fun _ ↦ true), trivial⟩

theorem apart_all (f : Mask) : f.apart all := by
  rintro _ _ ⟨_, _, _, hn⟩
  exact hn trivial

theorem piece_all : f.piece all d ↔ f.wall d := and_iff_left (meets_all _)

end TopologyByExample.FixedPointIndex.Cubical.Mask
