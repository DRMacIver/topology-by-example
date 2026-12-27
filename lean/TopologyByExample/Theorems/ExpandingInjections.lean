/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShortDistanceExpansion
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Data.Set.Card
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.MetricSpace.Pseudo.Constructions
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Injective maps expanding short distances

An injective self-map of a compact metric space which strictly expands
short distances is a permutation of a finite set. No uniform factor of
expansion is needed. Distinct orbits eventually stay apart at a common
scale, so finite subsets have uniformly bounded cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Metric

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] {K : Set X} {G : X → X} {r : ℝ}

/-- If a family of maps into a compact space eventually separates any
two different arguments by a fixed distance, the domain is finite. -/
theorem finite_of_eventually_separated {ι Y : Type*} {l : Filter ι} [l.NeBot]
    {S : Set Y} {f : ι → Y → X} (hk : IsCompact K) (hr : 0 < r)
    (hm : ∀ i, MapsTo (f i) S K)
    (hs : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ∀ᶠ i in l, r ≤ dist (f i x) (f i y)) :
    S.Finite := by
  classical
  obtain ⟨T, -, ht, hcov⟩ := hk.finite_cover_balls (half_pos hr)
  by_contra hinf
  obtain ⟨U, hu, huf, hcard⟩ := Set.Infinite.exists_subset_ncard_eq hinf (T.ncard + 1)
  have hall : ∀ᶠ i in l, ∀ x ∈ U, ∀ y ∈ U, x ≠ y → r ≤ dist (f i x) (f i y) := by
    refine (eventually_all_finite huf).mpr fun x hx ↦
      (eventually_all_finite huf).mpr fun y hy ↦ ?_
    by_cases h : x = y
    · exact Eventually.of_forall fun _ hne ↦ (hne h).elim
    exact (hs x (hu hx) y (hu hy) h).mono fun _ hi _ ↦ hi
  obtain ⟨i, hi⟩ := hall.exists
  have hmem (x : Y) (hx : x ∈ U) : ∃ z ∈ T, dist (f i x) z < r / 2 :=
    by
      obtain ⟨z, hz, hd⟩ := mem_iUnion₂.mp (hcov (hm i (hu hx)))
      exact ⟨z, hz, hd⟩
  have : Nonempty X := (Set.nonempty_of_ncard_ne_zero (by omega : U.ncard ≠ 0)).elim
    fun x _ ↦ ⟨f i x⟩
  choose! a ha hd using hmem
  obtain ⟨x, hx, y, hy, hxy, he⟩ :=
    exists_ne_map_eq_of_ncard_lt_of_maps_to (by omega : T.ncard < U.ncard) ha ht
  have h := hd x hx
  rw [he] at h
  exact (hi x hx y hy hxy).not_gt
    ((dist_triangle_right (f i x) (f i y) (a y)).trans_lt (by linarith [hd y hy]))

namespace ExpandsShortDistances

/-- Distinct orbits eventually stay separated at a common scale. -/
theorem eventually_separated (h : ExpandsShortDistances G K r) (hr : 0 < r)
    (hk : IsCompact K) (hg : Continuous G) (hm : MapsTo G K K) (hi : InjOn G K) :
    ∃ ε > 0, ∀ x ∈ K, ∀ y ∈ K, x ≠ y →
      ∀ᶠ n : ℕ in atTop, ε ≤ dist (G^[n] x) (G^[n] y) := by
  let D (p : X × X) := dist p.1 p.2
  let E (p : X × X) := dist (G p.1) (G p.2)
  have hd : Continuous D := continuous_fst.dist continuous_snd
  have he : Continuous E := (hg.comp continuous_fst).dist (hg.comp continuous_snd)
  have hc := (hk.prod hk).inter_right ((isClosed_Ici (a := r)).preimage hd)
  have hp : ∀ p ∈ K ×ˢ K ∩ D ⁻¹' Ici r, 0 < E p := by
    intro p hp
    exact dist_pos.mpr fun e ↦ (dist_pos.mp (hr.trans_le hp.2)) (hi hp.1.1 hp.1.2 e)
  obtain ⟨ε, hε, hl⟩ := hc.exists_forall_le' he.continuousOn hp
  refine ⟨ε, hε, fun x hx y hy hxy ↦ ?_⟩
  let d := dist x y
  have h0 : 0 < d := dist_pos.mpr hxy
  obtain ⟨δ, hδ, hgap⟩ := h.exists_gap hk hg (lt_min hε h0)
  have bound (n : ℕ) : min ε (d + n * δ) ≤ dist (G^[n] x) (G^[n] y) := by
    induction n with
    | zero => simp [d]
    | succ n ih =>
      rw [iterate_succ_apply', iterate_succ_apply', Nat.cast_succ]
      have hx' := hm.iterate n hx
      have hy' := hm.iterate n hy
      rcases le_total r (dist (G^[n] x) (G^[n] y)) with hge | hle
      · exact (min_le_left _ _).trans (hl (_, _) ⟨⟨hx', hy'⟩, hge⟩)
      have hl' : min ε d ≤ dist (G^[n] x) (G^[n] y) :=
        (min_le_min le_rfl (le_add_of_nonneg_right (by positivity))).trans ih
      have hg' := hgap _ hx' _ hy' ⟨hl', hle⟩
      rcases le_total ε (d + n * δ) with h1 | h1
      · rw [min_eq_left h1] at ih
        exact (min_le_left _ _).trans (by linarith)
      · rw [min_eq_right h1] at ih
        exact (min_le_right _ _).trans (by linarith)
  obtain ⟨N, hN⟩ := exists_nat_gt (ε / δ)
  filter_upwards [eventually_ge_atTop N] with n hn
  have hd' := (div_lt_iff₀ hδ).mp (hN.trans_le (Nat.cast_le.mpr hn))
  exact le_trans (le_min le_rfl (by linarith)) (bound n)

/-- A continuous injection on a compact invariant set can strictly
expand short distances only if the set is finite. -/
theorem finite (h : ExpandsShortDistances G K r) (hr : 0 < r)
    (hk : IsCompact K) (hg : Continuous G) (hm : MapsTo G K K) (hi : InjOn G K) :
    K.Finite := by
  obtain ⟨ε, hε, he⟩ := h.eventually_separated hr hk hg hm hi
  exact finite_of_eventually_separated (f := fun n : ℕ ↦ G^[n]) hk hε hm.iterate he

end ExpandsShortDistances

end TopologyByExample
