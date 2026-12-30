/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.StableOpen
public import TopologyByExample.Theorems.PlanarLipschitz.Obstruction
public import TopologyByExample.Theorems.PlanarLipschitz.Detour
import Mathlib.Tactic.Linarith

/-!
# Short detours and arbitrary small open covers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K U : Set ℂ} {f : ℂ → ℂ} {V : ℂ → Set ℂ}

namespace Displacement

variable (D : Displacement K f)

/-- Every sufficiently fine family covering an open neighbourhood has
an overlapping pair for which a detour cannot be made even in the whole
neighbourhood. No uniform positive lower bound on the sizes is needed. -/
theorem cover_obstruction (ho : IsOpen U) (hi : K ⊆ U)
    (hv : ∀ x ∈ K, IsOpen (V x)) (hs : ∀ x ∈ K, V x ⊆ ball x D.R)
    (hcov : ∀ z ∈ U, ∃ x ∈ K, z ∈ V x) :
    ∃ x ∈ K, ∃ y ∈ K, (V x ∩ V y).Nonempty ∧
      ¬JoinedIn (U ∩ ball (f x) (D.a / 2)) (f x) (f y) ∧
      ¬JoinedIn (U ∩ ball (f y) (D.a / 2)) (f y) (f x) := by
  obtain ⟨W, hw, hc, hk, hcl, hj⟩ := stable_open D.compact D.conn ho hi D.pos
  have h₁ : W ⊆ thickening 1 K := by
    intro z hz
    obtain ⟨x, hx, hx'⟩ := hcov z (hcl (subset_closure hz))
    exact mem_thickening_iff.mpr ⟨x, hx, (mem_ball.mp (hs _ hx hx')).trans_le
      (by linarith [D.radius_small, D.radius_unit, D.pos])⟩
  obtain ⟨B⟩ := bearings D.toCarrier hw hc hk h₁
  obtain ⟨z, hz, x, hx, y, hy, hx', hy', hg⟩ := D.obstruction B
    (D.closed h₁ hw) (D.cobounded h₁) D.sub hv hs
    (fun _ h ↦ hcov _ (hcl (D.frontier_subset h₁ hw h)))
  have he := (D.closed h₁ hw).frontier_subset hz
  have h (u v) (hu : u ∈ K) (hv' : v ∈ K) (hu' : z ∈ V u)
      (hgap : 0 ≤ B.gap (f u) (f v) z) :
      ¬JoinedIn (U ∩ ball (f u) (D.a / 2)) (f u) (f v) := by
    intro hpath
    refine hgap.not_gt (B.negative_of_joined (D.maps hu) (D.maps hv') D.preconnected
      D.sub (D.remote h₁) he ?_ ?_ (hj _ (D.maps hu) _ (D.maps hv') hpath))
    · linarith [D.distant hu (mem_ball.mp (hs _ hu hu')), D.pos]
    rw [dist_comm]
    linarith [D.far (D.maps hu), D.large, D.scale_lt]
  exact ⟨x, hx, y, hy, ⟨z, hx', hy'⟩, h _ _ hx hy hx' hg,
    h _ _ hy hx hy' (by rwa [B.gap_comm])⟩

end Displacement

end TopologyByExample.PlanarLipschitz
