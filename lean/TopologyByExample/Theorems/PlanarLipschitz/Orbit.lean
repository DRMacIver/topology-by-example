/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Limits
public import TopologyByExample.Theorems.PlanarLipschitz.Minimal
public import TopologyByExample.Theorems.PlanarLipschitz.Growth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# A minimal subsystem of failures of local connectedness

An escaping trace starts at every positive scale. Taking limits at scale
zero removes the first step while retaining the possibility of escape.
The image of each limiting start therefore fails local connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ} {a R : ℝ} {x : ℂ}

/-- A point has no connected neighbourhood within the specified relative
ball. These neighbourhoods need not be open. -/
def Torn (K : Set ℂ) (a : ℝ) (x : ℂ) : Prop :=
  ¬∃ S ∈ 𝓝[K] x, S ⊆ K ∩ ball x a ∧ IsPreconnected S

/-- The set of limiting starting points is preserved by the map. -/
theorem limits_invariant (hf : ContinuousOn f K) (hm : MapsTo f K K) (hr : 0 < R) :
    MapsTo f (limits K f a R) (limits K f a R) := by
  intro p hp
  refine ⟨hm hp.1, Metric.mem_closure_iff.mpr fun ε hε ↦ ?_⟩
  obtain ⟨_, _, _, _, _, _, _, h⟩ := step_near_limit hf hm hr hp hε
  exact h

/-- The neighbourhood obstruction is uniform on all image points. -/
theorem torn_image (hf : ContinuousOn f K) (hm : MapsTo f K K) (hr : 0 < R)
    (hx : x ∈ limits K f a R) : Torn K (a / 2) (f x) := by
  rintro ⟨S, hs, hsub, hc⟩
  obtain ⟨ε, he, hu⟩ := Metric.mem_nhdsWithin_iff.mp hs
  obtain ⟨p, hp, q, hq, hp', hq', ⟨s, hs', hb⟩, -⟩ := step_near_limit hf hm hr hx he
  have hps : p ∈ S := hu ⟨mem_ball.mpr hp', hp⟩
  refine hb.no_connected hs' ?_ hc hps (hu ⟨mem_ball.mpr hq', hq⟩)
  intro y hy
  exact ⟨(hsub hy).1, mem_ball.mpr (by
    linarith [dist_triangle_right y p (f x), mem_ball.mp (hsub hps).2,
      mem_ball.mp (hsub hy).2])⟩

/-- The compact minimal subsystem exists whenever the displacement
argument lifts, including on invariant subcontinua. -/
theorem Displacement.bad_set (D : Displacement K f) :
    ∃ M ⊆ K, M.Nonempty ∧ IsCompact M ∧ MapsTo f M M ∧ f '' M = M ∧
      (∀ x ∈ M, closure (range fun n : ℕ ↦ f^[n] x) = M) ∧
        ∀ x ∈ M, Torn K (D.a / 2) x := by
  let S := limits K f D.a D.R
  have hsub : S ⊆ K := fun _ hx ↦ hx.1
  have hne : S.Nonempty := limits_nonempty D.compact fun _ hr ↦
    D.growth (by norm_num) hr le_rfl
  have hmi : MapsTo f S S := limits_invariant D.cont D.maps D.radius_pos
  obtain ⟨M, hs, hM, hco, hmap, he, hd⟩ :=
    minimal_invariant (compact_limits D.compact) hne (D.cont.mono hsub) hmi
  refine ⟨M, hs.trans hsub, hM, hco, hmap, he, hd, ?_⟩
  intro x hx
  obtain ⟨p, hp, rfl⟩ := he.symm ▸ hx
  exact torn_image D.cont D.maps D.radius_pos (hs hp)

/-- On every nonseparating plane continuum a fixed-point-free continuous
map has a minimal compact subsystem consisting entirely of points without
a connected neighbourhood at one uniform scale. -/
theorem bad_orbits (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : ContinuousOn f K) (hm : MapsTo f K K) (hn : ∀ x ∈ K, f x ≠ x) :
    ∃ a > 0, ∃ M ⊆ K, M.Nonempty ∧ IsCompact M ∧ MapsTo f M M ∧ f '' M = M ∧
      (∀ x ∈ M, closure (range fun n : ℕ ↦ f^[n] x) = M) ∧ ∀ x ∈ M, Torn K a x := by
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf hm hn
  exact ⟨D.a / 2, half_pos D.pos, D.bad_set⟩

/-- A continuous self-map has a fixed point if every forward orbit meets
a point with arbitrarily small connected neighbourhoods. -/
theorem fixed_of_orbits (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (h : ∀ x ∈ K, ∃ n : ℕ, ∀ a > 0,
      ∃ S ∈ 𝓝[K] (f^[n] x), S ⊆ K ∩ ball (f^[n] x) a ∧ IsPreconnected S) :
    ∃ x ∈ K, f x = x := by
  by_contra! hn
  obtain ⟨a, ha, M, hs, ⟨x, hx⟩, _, hi, _, _, ht⟩ := bad_orbits hk hc ho hf hm hn
  obtain ⟨n, hgood⟩ := h x (hs hx)
  exact ht _ (hi.iterate n hx) (hgood a ha)

end TopologyByExample.PlanarLipschitz
