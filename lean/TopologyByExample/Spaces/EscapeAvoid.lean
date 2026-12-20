/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapeRows

/-!
# Avoiding previous generators

A new compact piece must miss certain generators already constructed. Here
we prove that the centre can be thickened to a basic neighbourhood without
losing this avoidance, using just the local conditions below the current stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.Escaping

variable {a : I} {R : I → Row} (h : ∀ b < a, Shape b (fun i ↦ R i) (R b))
  (x : Iio a)

private theorem sub_generator (r : Row) (i : I) (n : ℕ) : r.N i n ⊆ r.G i :=
  (r.anti i (Nat.zero_le n)).trans subset_union_left

include h in
private theorem avoid_below {y : I} (hy : y < x.val) :
    ∀ᶠ k in atTop, Disjoint ((R x).N x k) ((R y).G y) := by
  obtain ⟨n, hn⟩ := (h x x.prop).late ⟨y, hy⟩
  refine eventually_atTop.2 ⟨n, fun k hk ↦ disjoint_left.2 ?_⟩
  intro z hz hz'
  rcases hz with rfl | hz
  · exact hy.not_ge ((h y (hy.trans x.prop)).below hz')
  obtain ⟨j, hkj, hj⟩ := mem_iUnion₂.1 hz
  exact disjoint_left.1 (hn j (hk.trans hkj)) hj hz'

include h in
private theorem omit_point {z : I} (hz : x.val ≠ z) :
    ∀ᶠ k in atTop, z ∉ (R x).N x k := by
  rcases lt_or_gt_of_ne hz with hlt | hlt
  · exact Eventually.of_forall fun k hz' ↦
      hlt.not_ge ((h x x.prop).below (sub_generator _ _ k hz'))
  filter_upwards [avoid_below h x hlt] with k hk
  exact fun hz' ↦ disjoint_left.1 hk hz' (Or.inl ((R z).mem z 0))

include h in
private theorem avoid_neighbourhood (y : I) (hy : y < a) (l : ℕ)
    (hx : x.val ∉ (R y).N y l) :
    ∀ᶠ k in atTop, Disjoint ((R x).N x k) ((R y).N y l) := by
  induction y using WellFoundedLT.induction generalizing l with
  | ind y ih =>
    have hne : x.val ≠ y := fun e ↦ hx (e.symm ▸ (R y).mem y l)
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · obtain ⟨n, hn⟩ := (h y hy).late ⟨x, hlt⟩
      have early : ∀ᶠ k in atTop, ∀ j ∈ Ico l n, Disjoint ((R x).N x k) ((R y).P j) := by
        refine (eventually_all_finite (finite_Ico l n)).2 fun j hj ↦ ?_
        rcases (h y hy).piece j with he | ⟨i, m, he⟩
        · simp [he]
        rw [he]
        refine ih i i.prop (lt_trans i.prop hy) m fun hxi ↦ hx (Or.inr ?_)
        exact mem_iUnion₂.2 ⟨j, hj.1, he.symm ▸ hxi⟩
      filter_upwards [early, omit_point h x hne] with k hk ho
      refine disjoint_left.2 fun z hz hz' ↦ ?_
      rcases hz' with rfl | hz'
      · exact ho hz
      obtain ⟨j, hlj, hj⟩ := mem_iUnion₂.1 hz'
      rcases lt_or_ge j n with hlt' | hge
      · exact disjoint_left.1 (hk j ⟨hlj, hlt'⟩) hz hj
      exact disjoint_left.1 (hn j hge) hj (sub_generator _ _ k hz)
    exact (avoid_below h x hlt).mono fun k hk ↦ hk.mono_right (sub_generator _ _ _)

include h in
/-- A centre outside a previous generator has a basic neighbourhood disjoint from it. -/
theorem avoid_old (y : Iio a) (hx : x.val ∉ (R y).G y) :
    ∃ k, Disjoint ((R x).N x k) ((R y).G y) := by
  have hne : x.val ≠ y.val := fun e ↦ hx (Or.inl (e.symm ▸ (R y).mem y 0))
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · have hf : ((R y).E ∩ (R x).D x).Finite := (h y y.prop).finite ⟨x, hlt⟩
    have he : ∀ᶠ k in atTop, ∀ z ∈ (R y).E ∩ (R x).D x, z ∉ (R x).N x k := by
      refine (eventually_all_finite hf).2 fun z hz ↦ omit_point h x ?_
      exact fun e ↦ hx (Or.inr (e.symm ▸ hz.1))
    obtain ⟨k, hd, hk⟩ := ((avoid_neighbourhood h x y y.prop 0
      (fun hx' ↦ hx (Or.inl hx'))).and he).exists
    refine ⟨k, disjoint_left.2 fun z hz hz' ↦ ?_⟩
    rcases hz' with hd' | he'
    · exact disjoint_left.1 hd hz hd'
    exact hk z ⟨he', (R x).anti x (Nat.zero_le k) hz⟩ hz
  exact (avoid_below h x hlt).exists

end TopologyByExample.Escaping
