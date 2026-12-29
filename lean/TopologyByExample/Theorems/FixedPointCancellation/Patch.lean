/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Edge
public import TopologyByExample.Theorems.FixedPointCancellation.Skeleton

/-!
# Restricting an edge adjustment to a prescribed open set

Thicken the compact target in the region where the edge may move.
A change smaller than the thickness can only create crossings on the
part of the edge lying over this thickening.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep.Grid

variable {m : ℕ} {P Q : Grid m}

open Cancellation

variable {H : E m ≃ₜ E m} {A T : Set (V m)} {O : Set (E m)} {ε : ℝ}

/-- Change the ambient homeomorphism near the contacts with a compact
part of the base hyperplane, making every surviving contact affine. -/
theorem edge_patch (hm : 3 ≤ m) (hH : Inside H univ)
    (ha : A ∈ P.cell 1) (ht : IsCompact T) (ho : IsOpen O)
    (hsub : ∀ x ∈ A, H (x, 0) ∈ base m '' T → H (x, 0) ∈ O)
    (hε : 0 < ε) :
    ∃ L : E m ≃ₜ E m, Inside L O ∧ (∀ y, dist (L y) y < ε) ∧
      ∀ x ∈ A, L (H (x, 0)) ∈ base m '' T → AffineAt (H.trans L) (x, 0) := by
  let C := base m '' A
  have hb := (base m).continuous_of_finiteDimensional
  have hc : IsCompact C := (P.compact ha).image hb
  have hu : base m '' T ⊆ O ∪ (H '' C)ᶜ := by
    intro y hy
    by_cases hz : y ∈ H '' C
    · obtain ⟨_, ⟨x, hx, rfl⟩, rfl⟩ := hz
      exact .inl (hsub x hx hy)
    exact .inr hz
  obtain ⟨δ, hδ, hδ'⟩ := (ht.image hb).exists_cthickening_subset_open
    (ho.union (hc.image H.continuous).isClosed.isOpen_compl) hu
  let K := C ∩ H ⁻¹' cthickening δ (base m '' T)
  have hk : IsCompact K := hc.inter_right (isClosed_cthickening.preimage H.continuous)
  have hko : MapsTo H K O := fun x hx ↦
    (hδ' hx.2).resolve_right (fun h ↦ h (mem_image_of_mem _ hx.1))
  obtain ⟨a, b, hne, he, -, -⟩ := P.edge ha
  have hs : K ⊆ base m '' segment ℝ a b := he ▸ (inter_subset_left : K ⊆ C)
  obtain ⟨L, hl, hd, ha'⟩ := affine_edge hm hH hk hne hs ho hko (lt_min hδ hε)
  refine ⟨L, hl, fun y ↦ (lt_min_iff.mp (hd y)).2, fun x hx h ↦ ?_⟩
  obtain ⟨y, hy, hy'⟩ := h
  apply ha'
  · refine ⟨mem_image_of_mem (base m) hx, mem_cthickening_of_dist_le _ _ _ _
      (mem_image_of_mem (base m) hy) ?_⟩
    rw [hy', dist_comm]
    exact (lt_min_iff.mp (hd _)).1.le
  · exact congrArg Prod.snd hy'.symm

end TopologyByExample.FixedPointIndex.Sweep.Grid
