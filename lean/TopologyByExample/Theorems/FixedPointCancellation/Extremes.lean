/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Edges
public import TopologyByExample.Theorems.FixedPointCancellation.Inverse
import Mathlib.Tactic.Linarith

/-!
# Regularization at both extreme dimensions

After treating the source edges, interchange source and target and
keep the original source edges fixed on a neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep.Grid

variable {m : ℕ} {P Q : Grid m}

open Cancellation

variable {H : E m ≃ₜ E m} {O : Set (E m)} {ε : ℝ}

private theorem reverse_edges (hm : 2 ≤ m) (hw : EdgePosition m) (hH : Inside H univ)
    (hd : P.Dim Q H)
    (ho : IsOpen O) (hO : ∀ y : V m, ‖y‖ ≤ 1 / 4 → (y, (0 : ℝ)) ∈ O)
    (h : Q.AffineEdges H (P.cell 1)) (hε : 0 < ε) :
    ∃ N : E m ≃ₜ E m, Inside N O ∧ (∀ y, dist (N y) y < ε) ∧
      Q.AffineEdges (H.trans N) (P.cell 1) ∧
      P.AffineEdges (H.trans N).symm (Q.cell 1) := by
  let U := (H ⁻¹' O) \ (base m '' carrier (P.cell 1))
  have hu : IsOpen U := (ho.preimage H.continuous).sdiff
    ((compact_carrier (P := P) (Subset.refl (P.cell 1))).image
      (base m).continuous_of_finiteDimensional).isClosed
  have hsub (x) (hx : x ∈ carrier (Q.cell 1))
      (_ : H.symm (x, 0) ∈ base m '' carrier (P.cell m)) : H.symm (x, 0) ∈ U := by
    refine ⟨?_, Dim.off_edges hm hd.inverse hx⟩
    obtain ⟨A, ha, hx⟩ := mem_iUnion₂.mp hx
    rw [mem_preimage, H.apply_symm_apply]
    exact hO x (Q.bound ha x hx)
  obtain ⟨r, hr, hr'⟩ := Metric.uniformContinuous_iff.mp hH.uniform _ hε
  obtain ⟨M, hM, hM', he⟩ := edge_family hw hH.symm hd.inverse hu hsub (Q.finite 1)
    (Subset.refl _) hr
  let N := (H.symm.trans M.symm).trans H
  have hN : Inside N O := (hM.symm.mono sdiff_subset).conjugate H
  have heq : H.trans N = (H.symm.trans M).symm := by
    ext x : 1
    simp [N]
  refine ⟨N, hN, fun y ↦ ?_, ?_⟩
  · have h' := hM' (M.symm (H.symm y))
    rw [M.apply_symm_apply, dist_comm] at h'
    simpa only [N, Homeomorph.trans_apply, H.apply_symm_apply] using hr' h'
  rw [heq, Homeomorph.symm_symm]
  refine ⟨fun A ha x hx h' ↦ ?_, he⟩
  have h0 : (x, (0 : ℝ)) ∉ U := fun h ↦
    h.2 (mem_image_of_mem (base m) (mem_biUnion ha hx))
  change H (M.symm (x, 0)) ∈ _ at h'
  rw [hM.symm.fix h0] at h'
  apply (h A ha x hx h').congr
  filter_upwards [hM.symm.germ h0] with z hz
  exact congrArg H hz

/-- Complete the preparation with affine motion near both kinds of
extreme contacts. -/
theorem extremes (hm : 2 ≤ m) (hw : EdgePosition m) (hH : Inside H univ)
    (hd : P.Depth Q H 0 0)
    (ho : IsOpen O) (hO : ∀ y : V m, ‖y‖ ≤ 1 / 4 → (y, (0 : ℝ)) ∈ O) (hε : 0 < ε) :
    ∃ L : E m ≃ₜ E m, Inside L O ∧ (∀ y, dist (L y) y < ε) ∧
      P.Prepared Q (H.trans L) := by
  have hsub (x) (_ : x ∈ carrier (P.cell 1))
      (hy : H (x, 0) ∈ base m '' carrier (Q.cell m)) : H (x, 0) ∈ O := by
    obtain ⟨y, hy, he⟩ := hy
    obtain ⟨B, hb, hy⟩ := mem_iUnion₂.mp hy
    rw [← he]
    exact hO y (Q.bound hb y hy)
  obtain ⟨δ, hδ, hstable⟩ := P.stable Q H
  let r := min δ ε / 2
  have hr : 0 < r := half_pos (lt_min hδ hε)
  obtain ⟨L, hL, hL', he⟩ := edge_family hw hH hd.dimension ho hsub (P.finite 1)
    (Subset.refl _) hr
  have hd' := hd.inherit (hstable L (fun y ↦ (hL' y).trans_le
    ((half_le_self (lt_min hδ hε).le).trans (min_le_left _ _))))
  obtain ⟨N, hN, hN', ha, hb⟩ := reverse_edges hm hw (hH.trans hL.global) hd'.dimension ho hO he hr
  have hs (y) : dist ((L.trans N) y) y < min δ ε := by
    rw [Homeomorph.trans_apply]
    exact (dist_triangle _ (L y) _).trans_lt
      ((add_lt_add (hN' (L y)) (hL' y)).trans_eq (add_halves _))
  have hd'' := hd.inherit (hstable (L.trans N) (fun y ↦ (lt_min_iff.mp (hs y)).1))
  let H' := (H.trans L).trans N
  refine ⟨_, hL.trans hN, fun y ↦ (lt_min_iff.mp (hs y)).2, hd''.dimension,
    hd''.unique (Nat.zero_le _), ?_⟩
  intro p q A B hA hB hp hor x hx y hy h
  change H' (x, 0) = (y, 0) at h
  rcases hor with rfl | rfl
  · have : q = m := by omega
    subst q
    exact ha A hA x hx ⟨y, mem_biUnion hB hy, h.symm⟩
  have : p = m := by omega
  subst p
  have hh : H'.symm (y, 0) = (x, 0) := H'.symm_apply_eq.mpr h.symm
  exact (hb B hB y hy ⟨x, mem_biUnion hA hx, hh.symm⟩).inverse hh

end TopologyByExample.FixedPointIndex.Sweep.Grid
