/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Limit
public import TopologyByExample.Spaces.OdSpace.Stretch
public import TopologyByExample.Theorems.TinyBundle037

/-!
# Proper subcontinua of the turning-word limit

Cofinally many visits to the hub would put a full tip in every projection.
A connected projection containing the hub and a tip contains the entire arm.
Its preceding projection is then the whole star. Hence a proper subcontinuum
eventually projects into a single open arm.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open SequentialInverseLimit
open OdSpace (origin leg coord single_direction segment_subset eq_leg_of_ne)

variable {A : Set Space} {k n : ℕ}

theorem fold_tip (n : ℕ) (d : Arm) : fold n (leg d 2) = leg terminal 2 :=
  fold_tail _ _ ⟨by norm_num, le_rfl⟩

private theorem tip_of_later_hub (hk : k < n) (h : origin 5 ∈ stage n '' A) :
    ∃ i : Arm, leg i 2 ∈ stage k '' A := by
  cases n with
  | zero => omega
  | succ n =>
    have hle : k ≤ n := Nat.le_of_lt_succ hk
    clear hk
    induction hle using Nat.decreasingInduction with
    | self =>
      refine ⟨initial, ?_⟩
      rw [← image_stage, ← fold_origin]
      exact mem_image_of_mem _ h
    | of_succ j hj ih =>
      obtain ⟨d, hd⟩ := ih
      refine ⟨terminal, ?_⟩
      rw [← image_stage, ← fold_tip j d]
      exact mem_image_of_mem _ hd

private theorem full_of_tip_hub (hc : IsPreconnected A)
    (h : origin 5 ∈ stage (n + 1) '' A) (ht : ∃ d : Arm, leg d 2 ∈ stage (n + 1) '' A) :
    stage n '' A = univ := by
  obtain ⟨d, hd⟩ := ht
  have hc' := hc.image _ (stage (n + 1)).continuous.continuousOn
  rw [← image_stage]
  apply eq_univ_of_forall
  intro y
  obtain ⟨r, hr, hr'⟩ := fold_covers n d y
  exact ⟨leg d r, segment_subset (n := 4) hc' h hd ⟨by norm_num, le_rfl⟩ hr, hr'⟩

/-- All sufficiently late projections of a proper subcontinuum miss the hub. -/
theorem avoids_hub (hk : IsCompact A) (hc : IsPreconnected A) (hp : A ≠ univ) :
    ∃ N, ∀ n ≥ N, origin 5 ∉ stage n '' A := by
  by_contra! h
  have ht (k : ℕ) : ∃ i : Arm, leg i 2 ∈ stage k '' A := by
    obtain ⟨m, hm, ho⟩ := h (k + 1)
    exact tip_of_later_hub hm ho
  apply hp
  apply eq_univ_of_cofinally_full_projections (X := fun _ ↦ T) system hk
  intro n
  obtain ⟨m, hm, ho⟩ := h (n + 1)
  cases m with
  | zero => omega
  | succ m => exact ⟨m, by omega, full_of_tip_hub hc ho (ht _)⟩

/-- Late projections of a proper subcontinuum admit a single injective radial coordinate. -/
theorem late_arm (hk : IsCompact A) (hc : IsPreconnected A) (hp : A ≠ univ) :
    ∃ N, ∀ n ≥ N, ∃ d : Arm, InjOn (coord d) (stage n '' A) := by
  obtain ⟨N, hN⟩ := avoids_hub hk hc hp
  refine ⟨N, fun n hn ↦ ?_⟩
  obtain ⟨d, hd⟩ := single_direction (n := 4)
    (hc.image _ (stage n).continuous.continuousOn) (hN _ hn)
  refine ⟨d, fun x hx y hy he ↦ ?_⟩
  exact (eq_leg_of_ne (hd _ hx)).trans ((congrArg (leg d) he).trans (eq_leg_of_ne (hd _ hy)).symm)

/-- Two proper subcontinua cannot cover the limit. -/
theorem indecomposable : IndecomposableSpace Space := by
  intro A B hk hc hk' hc' he
  by_contra! hn
  obtain ⟨M, hM⟩ := avoids_hub hk hc hn.1
  obtain ⟨N, hN⟩ := avoids_hub hk' hc' hn.2
  obtain ⟨x, hx⟩ := surjective_stage (max M N) (origin 5)
  have hu : x ∈ A ∪ B := by rw [he]; trivial
  rcases hu with h | h
  · exact hM _ (le_max_left _ _) ⟨x, h, hx⟩
  · exact hN _ (le_max_right _ _) ⟨x, h, hx⟩

theorem eventually_separated (hA : IsCompact A) {x : Space} (hx : x ∉ A) :
    ∃ N, ∀ n ≥ N, stage n x ∉ stage n '' A := by
  have h := mt (mem_compact_iff_projections (X := fun _ ↦ T) system hA x).mpr hx
  obtain ⟨N, hN⟩ := not_forall.mp h
  refine ⟨N, fun n hn ↦ ?_⟩
  rintro ⟨y, hy, he⟩
  exact hN ⟨y, hy, projection_eq_of_le (X := fun _ ↦ T) system hn he⟩

end TopologyByExample.Hoehn
