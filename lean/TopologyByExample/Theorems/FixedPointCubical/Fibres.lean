/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.JumpCount
public import TopologyByExample.Theorems.FixedPointCubical.Label

/-!
# Counting lifts of points in a compact set

When all lifts are interior points their number is locally constant.
Cutting out a small chart about one exceptional lift reduces the general
calculation to this case and a single local test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

open Seam

/-- The lifts in a given set. -/
def layer (π : X → Pt) (S : Set X) (a : Pt) := S ∩ π ⁻¹' {a}

/-- The number of lifts in the set, counted modulo two. -/
def loadAt (π : X → Pt) (S : Set X) (a : Pt) : Bit := (layer π S a).ncard

theorem Sheet.finite_layer (hp : Sheet π) (hs : IsCompact S) (a : Pt) :
    (layer π S a).Finite := by
  rw [← image_id (layer π S a)]
  refine finite_local (hs.inter_right (isClosed_singleton.preimage hp.continuous)) ?_
  intro x hx
  obtain ⟨r, hr⟩ := hp x
  filter_upwards [ball_mem_nhds x hr.pos] with y hy hs'
  exact hr.inj hy (mem_ball_self hr.pos) ((show π y = a from hs'.2).trans
    (show π x = a from hx.2).symm)

theorem ChartAt.load (hr : ChartAt π x r) (hp : Sheet π) (hs : IsCompact S)
    (ha : a ∈ ball (π x) r) :
    loadAt π S a = loadAt π (S \ ball x r) a + bit S (pick π x a) := by
  classical
  have hm := hr.pick_mem ha
  have hl := (hr.pick_spec ha).1
  have hd {z : X} (hz : π z = a) (hb : z ∈ ball x r) : z = pick π x a :=
    hr.inj hb hm (hz.trans hl.symm)
  have hsub : layer π (S \ ball x r) a ⊆ layer π S a := fun _ h ↦ ⟨h.1.1, h.2⟩
  by_cases hy : pick π x a ∈ S
  · have he : layer π S a = insert (pick π x a) (layer π (S \ ball x r) a) := by
      refine Subset.antisymm ?_ (insert_subset ⟨hy, hl⟩ hsub)
      intro z hz
      by_cases hb : z ∈ ball x r
      · exact Or.inl (hd hz.2 hb)
      exact Or.inr ⟨⟨hz.1, hb⟩, hz.2⟩
    have hn : pick π x a ∉ layer π (S \ ball x r) a := fun h ↦ h.1.2 hm
    rw [loadAt, he, ncard_insert_of_notMem hn
      (hp.finite_layer (hs.diff isOpen_ball) _), Nat.cast_add, Nat.cast_one, bit, ite_eq_left hy]
    rfl
  have he : layer π S a = layer π (S \ ball x r) a :=
    Subset.antisymm (fun _ hz ↦ ⟨⟨hz.1, fun hb ↦ hy (hd hz.2 hb ▸ hz.1)⟩, hz.2⟩) hsub
  rw [loadAt, he, bit, ite_eq_right hy, add_zero]
  rfl

theorem Sheet.no_load (hp : Sheet π) (hs : IsCompact S) (ha : a ∉ π '' S) :
    ∀ᶠ b in 𝓝 a, loadAt π S b = 0 := by
  filter_upwards [(hs.image hp.continuous).isClosed.isOpen_compl.mem_nhds ha] with b hb
  have he : layer π S b = ∅ := eq_empty_iff_forall_notMem.mpr fun z hz ↦ hb ⟨z, hz.1, hz.2⟩
  simp [loadAt, he]

theorem Sheet.constant_load (hp : Sheet π) (hs : IsCompact S)
    (ha : layer π S a ⊆ interior S) :
    ∀ᶠ b in 𝓝 a, loadAt π S b = loadAt π S a := by
  induction hl : (layer π S a).ncard using Nat.strong_induction_on generalizing S with
  | ind n ih =>
  by_cases he : a ∈ π '' S
  · obtain ⟨x, hx, rfl⟩ := he
    obtain ⟨d, hd⟩ := hp x
    obtain ⟨e, he, he'⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp (ha ⟨hx, rfl⟩))
    obtain ⟨r, hr, hr'⟩ := exists_between (lt_min hd.pos he)
    have hc := hd.shrink hr (lt_min_iff.mp hr').1.le
    have hb := (ball_subset_ball (lt_min_iff.mp hr').2.le).trans he'
    have hi : layer π (S \ ball x r) (π x) ⊆ interior (S \ ball x r) := by
      intro z hz
      have hn : z ∉ closedBall x r := fun hz' ↦ hz.1.2
        ((hd.inj (closedBall_subset_ball (lt_min_iff.mp hr').1 hz')
          (mem_ball_self hd.pos) hz.2).symm ▸ mem_ball_self hr)
      rw [mem_interior_iff_mem_nhds, sdiff_eq]
      exact inter_mem (mem_interior_iff_mem_nhds.mp (ha ⟨hz.1.1, hz.2⟩))
        (mem_of_superset (isClosed_closedBall.isOpen_compl.mem_nhds hn)
          (compl_subset_compl.mpr ball_subset_closedBall))
    have hd : (layer π (S \ ball x r) (π x)).ncard < n := by
      rw [← hl]
      apply ncard_lt_ncard _ (hp.finite_layer hs _)
      exact ⟨fun _ h ↦ ⟨h.1.1, h.2⟩, fun h ↦ (h ⟨hx, rfl⟩).1.2 (mem_ball_self hr)⟩
    have hrec := ih _ hd (hs.diff isOpen_ball) hi rfl
    filter_upwards [hrec, ball_mem_nhds (π x) hr] with b h₁ h₂
    rw [hc.load hp hs h₂, hc.load hp hs (mem_ball_self hr), h₁, hc.pick_apply
      (mem_ball_self hr), bit, bit, ite_eq_left hx, ite_eq_left (hb (hc.pick_mem h₂))]
  have h := hp.no_load hs he
  exact h.mono fun _ h' ↦ h'.trans h.self_of_nhds.symm

end TopologyByExample.FixedPointIndex.Cubical
