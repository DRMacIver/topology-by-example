/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneContacts.Avoid
public import TopologyByExample.Theorems.FixedPointSweep.Local
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite affine selections near the new plane contacts

Displace an edge away from the closed exceptional set for the inverse.
At a contact of the displaced edge with the plane we can then compose
a finite affine selection with an affine germ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation

/-- Displacing a compact part of a horizontal segment from the inverse image
of the exceptional set yields finite local affine selections at the contacts. -/
theorem DustAvoidance.rules (h : DustAvoidance) {H : E 2 ≃ₜ E 2}
    {K O : Set (E 2)} {a b : V 2} {ε : ℝ}
    (hH : Inside H univ) (hk : IsCompact K) (hne : a ≠ b) (hs : K ⊆ base 2 '' segment ℝ a b)
    (ho : IsOpen O) (hko : MapsTo H K O) (hε : 0 < ε) :
    ∃ M : E 2 ≃ₜ E 2, Inside M O ∧ (∀ y, dist (M y) y < ε) ∧
      ∀ x ∈ K, (M (H x)).2 = 0 → LocalRules (H.trans M) x := by
  obtain ⟨L, hL, hL', W, D, hw, hwo, hmap, hd, ha⟩ :=
    dense_models hH hk ho hko (half_pos hε)
  let F := H.trans L
  obtain ⟨δ, hδ, hmod⟩ :=
    Metric.uniformContinuous_iff.mp (hH.trans hL.global).uniform _ (half_pos hε)
  obtain ⟨g, hg, hg', hr, hdis⟩ :=
    h.avoid F.symm hd hk hne hs (hw.preimage F.continuous) hmap hδ
  let M := L.trans ((F.symm.trans g).trans F)
  have he : H.trans M = g.trans F := by
    ext x : 1
    change F (g (F.symm (F x))) = F (g x)
    rw [F.symm_apply_apply]
  refine ⟨M, hL.trans ((hg.conjugate F).mono hwo), fun y ↦ ?_, fun x hx hz ↦ ?_⟩
  · have ht : dist (M y) (F (F.symm (L y))) < ε / 2 := hmod (hg' _)
    rw [F.apply_symm_apply] at ht
    exact (dist_triangle (M y) (L y) y).trans_lt (by linarith [hL' y])
  change ((H.trans M) x).2 = 0 at hz
  rw [he] at hz ⊢
  have hn : F (g x) ∉ D := fun h' ↦ disjoint_left.mp hdis (mem_image_of_mem _ hx)
    ⟨_, h', F.symm_apply_apply (g x)⟩
  have hi : AffineAt F.symm (F (g x)) := ha _ (hg.maps (hmap hx)) hz hn
  have hgerm : LocalRules g x := ⟨univ, univ_mem, hr⟩
  exact hgerm.after_affine g.continuous (hi.inverse (F.symm_apply_apply _))

assert_standard_axioms DustAvoidance.rules

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
