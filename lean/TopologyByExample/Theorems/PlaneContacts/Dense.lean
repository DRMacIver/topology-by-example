/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneContacts.Sequence
import TopologyByExample.Theorems.FixedPointCancellation.Control
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Confining nonaffine crossings to a closed nowhere dense set

Make the inverse locally affine on a dense sequence in the base
hyperplane, using a compactly supported postcomposition. On a
compact neighbourhood of the relevant images the exceptional
set is compact and has empty interior in the plane.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation

open Cancellation TopologicalSpace

variable {m : ℕ} {K O : Set (E m)} {ε : ℝ} {H : E m ≃ₜ E m}

/-- The remainder in the base hyperplane. -/
structure Sparse (D : Set (E m)) : Prop where
  /-- Closed and bounded. -/
  compact : IsCompact D
  /-- Lies in the base plane. -/
  plane : ∀ x ∈ D, x.2 = 0
  /-- Empty relative interior in that plane. -/
  gaps : ∀ x ∈ D, ∀ r > 0, ∃ y ∉ D, y.2 = 0 ∧ dist y x < r

/-- The only points where the inverse can be nonaffine on the plane
in the indicated window form a compact, relatively nowhere dense set. -/
theorem dense_models (hH : Inside H univ) (hk : IsCompact K)
    (ho : IsOpen O) (hko : MapsTo H K O) (hε : 0 < ε) :
    ∃ L : E m ≃ₜ E m, Inside L O ∧ (∀ y, dist (L y) y < ε) ∧
      ∃ W D : Set (E m), IsOpen W ∧ W ⊆ O ∧ MapsTo (H.trans L) K W ∧ Sparse D ∧
        ∀ x ∈ W, x.2 = 0 → x ∉ D → AffineAt (H.trans L).symm x := by
  obtain ⟨U, hu, hu', hbuf⟩ := compact_buffer (hk.image H.continuous) ho hko.image_subset
  let p (n : ℕ) : E m := (denseSeq (V m) n, 0)
  obtain ⟨L, hl, hd, ha⟩ := install_sequence hH hu p hε
  let F := H.trans L
  have hf : MapsTo F K U := by
    intro x hx
    by_contra hn
    exact hn (mem_of_eq_of_mem (L.injective (hl _ hn)) (hu' (mem_image_of_mem _ hx)))
  have hf' : MapsTo F K O := (hbuf _ hl).maps.comp hko
  obtain ⟨W, hw, hW, hc, hB⟩ :=
    exists_open_between_and_isCompact_closure (hk.image F.continuous)
      (hu.inter ho) (subset_inter hf.image_subset hf'.image_subset)
  let D := closure W ∩ {x : E m | x.2 = 0} ∩ {x | AffineAt F.symm x}ᶜ
  have hk' : IsCompact D :=
    (hB.inter_right (isClosed_eq continuous_snd continuous_const)).inter_right
      (isOpen_affine F.symm).isClosed_compl
  refine ⟨L, hbuf _ hl, hd, W, D, hw, fun _ h ↦ (hc (subset_closure h)).2,
    image_subset_iff.mp hW, ⟨hk', fun _ h ↦ h.1.2, ?_⟩, fun x hx hp hn ↦ ?_⟩
  · intro x hx r hr
    obtain ⟨n, hn⟩ := (denseRange_denseSeq (V m)).exists_dist_lt x.1 hr
    have hd' : dist (p n) x < r := by
      rw [Prod.dist_eq, show x.2 = 0 from hx.1.2]
      exact max_lt ((dist_comm _ _).trans_lt hn) ((dist_self (0 : ℝ)).trans_lt hr)
    refine ⟨p n, fun h ↦ h.2 (ha n (hc h.1.1).1), rfl, hd'⟩
  exact by_contra fun h ↦ hn ⟨⟨subset_closure hx, hp⟩, h⟩

assert_standard_axioms dense_models

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
