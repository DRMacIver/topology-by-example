/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OdSpace.Paths

/-!
# The two-step covering property of the Ingram bond

The first inner piece of each leg covers leg zero. The inner half of leg zero covers
the whole star. Thus two iterations send any connected set meeting the origin and
an outer mark onto the star, even though some lobes stop short of the endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OdSpace

variable {n : ℕ} {i j : Fin (n + 1)} {s t r : ℝ}

/-- Any segment rising to a full peak yields preimages in the inner half. -/
theorem Lift.covers (h : Lift i j s t 0 1) (hr : r ∈ Icc 0 2) :
    ∃ a ∈ Icc (0 : ℝ) 1, bond (leg i a) = leg j r := by
  obtain ⟨f, _, _, _, hf, he⟩ := h
  let u : unitInterval := ⟨r / 2, by constructor <;> linarith [hr.1, hr.2]⟩
  refine ⟨f u, by simpa using hf u, ?_⟩
  rw [he u, show u.val * (1 + 1) = r from by dsimp [u]; ring]

theorem covers_zero (i : Fin (n + 1)) (hr : r ∈ Icc 0 2) :
    ∃ a ∈ Icc (0 : ℝ) 1, bond (leg i a) = leg 0 r :=
  (lift_first i (left_mem_Icc.mpr zero_le_one)).covers hr

theorem covers_from_zero (x : Star (n + 1)) :
    ∃ a ∈ Icc (0 : ℝ) 1, bond (leg 0 a) = x := by
  obtain ⟨q, r, hr, rfl⟩ := exists_leg x
  by_cases hq : q = 0
  · subst q
    exact covers_zero 0 hr
  · have h := lift_left 0 q hq (left_mem_Icc.mpr zero_le_one)
    simp only [Fin.val_zero, Nat.cast_zero, zero_div, sub_zero] at h
    exact h.covers hr

theorem surjective_bond : Surjective (bond (n := n)) := by
  intro x
  obtain ⟨r, _, hr⟩ := covers_from_zero x
  exact ⟨leg 0 r, hr⟩

/-- A point on the outer half of one of the legs. -/
def Tail (x : Star (n + 1)) : Prop :=
  ∃ (i : Fin (n + 1)) (r : ℝ), r ∈ Icc 1 2 ∧ x = leg i r

theorem Tail.bond_mem {x : Star (n + 1)} (h : Tail x) : Tail (bond x) := by
  obtain ⟨i, r, hr, rfl⟩ := h
  exact ⟨0, r, hr, bond_tail i hr⟩

theorem tail_bond_origin (n : ℕ) : Tail (bond (origin (n + 1))) :=
  ⟨0, 2, right_mem_Icc.mpr (by norm_num), bond_origin n⟩

variable {A : Set (Star (n + 1))}

/-- A connected set avoiding the origin is contained in a single open leg. -/
theorem single_direction (hc : IsPreconnected A) (ha : origin (n + 1) ∉ A) :
    ∃ i, ∀ x ∈ A, coord i x ≠ 0 := by
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨0, by simp⟩
  obtain ⟨i, hi⟩ := exists_coord_ne (show x ≠ origin _ from fun h ↦ ha (h ▸ hx))
  let C := {z : Star (n + 1) | z = leg i (coord i z)}
  let D := {z : Star (n + 1) | coord i z = 0}
  have hC : IsClosed C := isClosed_eq continuous_id ((continuous_leg i).comp (continuous_coord i))
  have hD : IsClosed D := isClosed_eq (continuous_coord i) continuous_const
  have hsub : A ⊆ C ∪ D := by
    intro z _
    exact or_iff_not_imp_right.mpr (fun he ↦ eq_leg_of_ne he)
  refine ⟨i, fun y hy he ↦ ?_⟩
  obtain ⟨z, hz, hz', hz''⟩ := isPreconnected_closed_iff.mp hc C D hC hD hsub
    ⟨x, hx, eq_leg_of_ne hi⟩ ⟨y, hy, he⟩
  have h : z = origin (n + 1) := (show z = leg i (coord i z) from hz').trans
    ((congrArg (leg i) hz'').trans (leg_zero i))
  exact ha (h ▸ hz)

/-- Connected sets containing both ends of a radial segment from the origin contain
all its points. -/
theorem segment_subset (hc : IsPreconnected A) (ha : origin (n + 1) ∈ A)
    (hi : leg i r ∈ A) (hr : r ∈ Icc 0 2) (hs : s ∈ Icc 0 r) : leg i s ∈ A := by
  by_cases he : s = 0
  · simpa [he] using ha
  have h := hc.intermediate_value ha hi (continuous_coord i).continuousOn
  rw [coord_origin, coord_leg i hr] at h
  obtain ⟨x, hx, hxs⟩ := h hs
  have hn : coord i x ≠ 0 := hxs.trans_ne he
  rwa [← hxs, ← eq_leg_of_ne hn]

/-- A connected subset meeting the centre and an outer mark covers the whole star
after two iterations. -/
theorem stretch (hc : IsPreconnected A) (ha : origin (n + 1) ∈ A)
    (ht : ∃ x ∈ A, Tail x) : bond '' (bond '' A) = univ := by
  obtain ⟨x, hx, i, r, hr, rfl⟩ := ht
  apply eq_univ_of_forall
  intro y
  obtain ⟨b, hb, he⟩ := covers_from_zero y
  obtain ⟨a, ha', he'⟩ := covers_zero i ⟨hb.1, by linarith [hb.2]⟩
  have hmem := segment_subset hc ha hx ⟨zero_le_one.trans hr.1, hr.2⟩
    ⟨ha'.1, ha'.2.trans hr.1⟩
  exact ⟨leg 0 b, ⟨leg i a, hmem, he'⟩, he⟩

end TopologyByExample.OdSpace
