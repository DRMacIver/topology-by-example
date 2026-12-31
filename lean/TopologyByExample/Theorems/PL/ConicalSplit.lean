/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.DirectionRadial
public import TopologyByExample.Theorems.PL.Split
import Mathlib.Tactic.Linarith

/-!
# A signed coordinate from a conical deletion

First remove the weight at the marked vertex. Straighten the remaining
weights radially into the cone on the link. The mass lost in this second
step measures the distance into the negative half of the new coordinate.
It vanishes whenever the marked vertex has positive weight.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter

namespace TopologyByExample.PL.Directions

variable {P : Type*} [PartialOrder P] [Fintype P] {s t : Set P} {a : P}

private theorem split_onto (ha : a ∈ s) (ht : t ⊆ s \ {a}) (hcomp : ∀ i ∈ t, a ≤ i ∨ i ≤ a)
    (e : level (s \ {a}) ≃ₜ ball t)
    (he : ∀ x ∈ part (s \ {a}) t, ∀ i, (e x).val.wt i = x.val.wt i)
    (r : ℝ) (z : Directions t) :
    ∃ x : Directions s, x.wt a + (radial e (x.erase a)).mass - (x.erase a).mass = r ∧
      radial e (x.erase a) = z := by
  rcases le_total 0 r with hr | hr
  · let v := z.recast (z.over_of_subset ht)
    obtain ⟨x, hx, hv⟩ := exists_adjoin ha v (fun i hi ↦ hcomp i (z.mem hi)) hr
    have hz : radial e v = z := ext (radial_on_base e he (x := v) (fun _ h ↦ z.mem h))
    refine ⟨x, ?_, hv ▸ hz⟩
    rw [hx, hv, hz, show v.mass = z.mass from rfl, add_sub_cancel_right]
  · obtain ⟨v, hm, hv⟩ := radial_onto e z (show z.mass ≤ z.mass - r by linarith)
    let x := v.recast (v.over_of_subset (show s \ {a} ⊆ s from sdiff_subset))
    have hx : x.wt a = 0 := v.off (by simp)
    have h : x.erase a = v := by
      ext i
      by_cases hi : i = a
      · subst i
        rw [erase_self, v.off (by simp)]
      rw [erase_wt _ hi]
      rfl
    refine ⟨x, ?_, by rw [h, hv]⟩
    rw [hx, h, hv, hm]
    linarith

/-- A conical complement of the open star suffices to split off the marked
coordinate as an entire real line. -/
theorem split_of_conical (ha : a ∈ s) (ht : t ⊆ s \ {a})
    (hcomp : ∀ i ∈ s \ {a}, i ∈ t ↔ a ≤ i ∨ i ≤ a)
    (hc : IsCone (part (s \ {a}) t)) : Nonempty (Split s a t) := by
  obtain ⟨e, he⟩ := disk_extension ht hc
  let side (x : Directions s) := radial e (x.erase a)
  let pos (x : Directions s) := x.wt a + (side x).mass - (x.erase a).mass
  have hs : Continuous side := (continuous_radial e).comp (continuous_erase _)
  have hp : Continuous pos :=
    ((continuous_wt a).add (continuous_mass.comp hs)).sub
      (continuous_mass.comp (continuous_erase a))
  have hk (x : Directions s) (hx : 0 < x.wt a) (i) :
      (side x).wt i = (x.erase a).wt i := by
    apply radial_on_base e he
    intro j hj
    have hm := (x.erase a).mem hj
    rw [erase_wt _ (show j ≠ a from hm.2)] at hj
    exact (hcomp j hm).mpr (x.chain.comparable hx hj)
  have hw (x : Directions s) (hx : 0 < x.wt a) : pos x = x.wt a := by
    have hz : (side x).mass = (x.erase a).mass :=
      Finset.sum_congr rfl fun i _ ↦ hk x hx i
    unfold pos
    rw [hz, add_sub_cancel_right]
  have hn (x : Directions s) (hx : 0 = x.wt a) : pos x ≤ 0 := by
    unfold pos
    rw [← hx, zero_add]
    exact sub_nonpos.mpr (radial_mass_le e _)
  have haxis (x : Directions s) : max (pos x) 0 = x.wt a := by
    rcases (x.nonneg a).eq_or_lt with h | h
    · exact (max_eq_right (hn x h)).trans h
    · rw [hw x h, max_eq_left h.le]
  refine ⟨⟨pos, side, hp, hs, ?_,
    split_onto ha ht (fun i hi ↦ (hcomp i (ht hi)).mp hi) e he, ?_, haxis, hk⟩⟩
  · intro x y h₁ h₂
    have h : x.wt a = y.wt a := by rw [← haxis x, ← haxis y, h₁]
    apply eq_of_erase_eq h
    apply radial_inj e _ h₂
    unfold pos at h₁
    rw [h₂, h] at h₁
    linarith only [h₁]
  · intro x
    rcases (x.nonneg a).eq_or_lt with hx | hx
    · rw [abs_of_nonpos (hn x hx)]
      unfold pos
      linarith only [x.erase_mass a, hx]
    · rw [hw x hx, abs_of_pos hx]
      have hz : (side x).mass = (x.erase a).mass :=
        Finset.sum_congr rfl fun i _ ↦ hk x hx i
      rw [hz, add_comm, erase_mass]

end TopologyByExample.PL.Directions
