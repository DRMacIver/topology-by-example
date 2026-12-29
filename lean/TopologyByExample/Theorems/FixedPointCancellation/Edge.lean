/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Target
public import TopologyByExample.Theorems.FixedPointCancellation.Parameter
public import TopologyByExample.Theorems.FixedPointCancellation.OnLines
public import TopologyByExample.Theorems.FixedPointCancellation.Control
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Affine crossing neighbourhoods along a straight edge

Make a small preliminary adjustment and approximate the target on
the edge by an ambient motion. The finitely many designated crossing
neighbourhoods retain their exact affine formulas.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

open Cancellation

variable {K O : Set (E m)} {H : E m ≃ₜ E m} {ε : ℝ}

theorem AffineAt.congr {F G : E m → E m} {x : E m} (h : AffineAt F x)
    (he : G =ᶠ[𝓝 x] F) : AffineAt G x := by
  obtain ⟨A, b, ha⟩ := h
  exact ⟨A, b, he.trans (show F =ᶠ[𝓝 x] fun z ↦ A z + b from ha)⟩

/-- The local input for the grid argument. A compact part of a straight
edge may be put in affine position at all crossings of the base plane. -/
def EdgePosition (m : ℕ) : Prop :=
  ∀ {H : E m ≃ₜ E m} {K O : Set (E m)} {a b : V m} {ε : ℝ},
    Inside H univ → IsCompact K → a ≠ b → K ⊆ base m '' segment ℝ a b →
    IsOpen O → MapsTo H K O → 0 < ε →
    ∃ L : E m ≃ₜ E m, Inside L O ∧ (∀ y, dist (L y) y < ε) ∧
      ∀ x ∈ K, (L (H x)).2 = 0 → AffineAt (H.trans L) x

/-- Regularize all crossings with the base hyperplane on a compact
subset of one edge whose image lies in the allowed support. -/
theorem affine_edge (hm : 3 ≤ m) (hH : Inside H univ) (hk : IsCompact K)
    {a b : V m} (hne : a ≠ b) (hs : K ⊆ base m '' segment ℝ a b)
    (ho : IsOpen O) (hko : MapsTo H K O) (hε : 0 < ε) :
    ∃ L : E m ≃ₜ E m, Inside L O ∧ (∀ y, dist (L y) y < ε) ∧
      ∀ x ∈ K, (L (H x)).2 = 0 → AffineAt (H.trans L) x := by
  obtain ⟨U, hu, hu', hbuf⟩ := compact_buffer hk (ho.preimage H.continuous) hko
  obtain ⟨r, hr, hr'⟩ := Metric.uniformContinuous_iff.mp hH.uniform _ (half_pos hε)
  obtain ⟨hl, hz, i, e, he, hki⟩ := edge_parameter hne hs
  obtain ⟨d, hd, hd'⟩ := relative_lines hm hk hl hu hu' hr
  obtain ⟨L, hL, hL', S, hS, hS', ha, f, hf, hf', hstat, hne⟩ :=
    edge_target hH hk hz he hki ho hko (half_pos hε) hd
  have hvo : IsOpen {z | (L (H z)).2 ≠ 0} :=
    isOpen_ne_fun (L.continuous.comp H.continuous).snd continuous_const
  obtain ⟨η, hη, hv⟩ := stationary_control hk hf hvo
    (fun x hx h ↦ hne x hx (not_not.mp h)) hstat
  obtain ⟨g, hg, hg', hfix, hfix', hclose⟩ := hd' f hf hf' S hS hS' hstat η hη
  let M := ((H.symm.trans g).trans H).trans L
  have heq (x) : M (H x) = L (H (g x)) := by simp [M]
  refine ⟨M, ((hbuf g hg).conjugate H).trans hL, ?_, fun x hx h ↦ ?_⟩
  · intro y
    obtain ⟨x, rfl⟩ := H.surjective y
    rw [heq]
    exact (dist_triangle _ (H (g x)) _).trans_lt (by linarith only [hr' (hg' x), hL' (H (g x))])
  rw [heq] at h
  have hx' := hv g hfix' hclose x hx (fun h' ↦ h' h)
  apply (ha x hx').congr
  filter_upwards [hfix x hx'] with z hz
  rw [Homeomorph.trans_apply, heq, hz, Homeomorph.trans_apply]

theorem edge_position (hm : 3 ≤ m) : EdgePosition m :=
  fun hH hk hne hs ho hko hε ↦ affine_edge hm hH hk hne hs ho hko hε

assert_standard_axioms affine_edge
assert_standard_axioms edge_position

end TopologyByExample.FixedPointIndex.Sweep
