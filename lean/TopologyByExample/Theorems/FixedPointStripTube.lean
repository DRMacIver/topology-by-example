/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPairRegion
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Thickening the strip without new projected returns

The condition on the starting point of a projected return persists
on a neighbourhood of the square of the strip. The tube lemma gives
one compact neighbourhood of the strip working in both factors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X] {c : ℝ → ℝ} {e : Space n → X}

/-- A compact neighbourhood on which projected returns remain
confined to a given open set of starting points. -/
theorem strip_tube (he : IsOpenEmbedding e) (f : X ≃ₜ X)
    (hc : Continuous c) {W : Set (Space n)} (ho : IsOpen W)
    (h : ∀ x ∈ stripSet n c, ∀ y ∈ stripSet n c, x.1 = y.1 → f (e x) = e y → x ∈ W) :
    ∃ D : Set (Space n), IsCompact D ∧ stripSet n c ⊆ interior D ∧
      ∀ x ∈ D, ∀ y ∈ D, x.1 = y.1 → f (e x) = e y → x ∈ W := by
  let R := {p : Space n × Space n | p.1.1 = p.2.1 ∧ f (e p.1) = e p.2}
  have hr : IsClosed R :=
    (isClosed_eq continuous_fst.fst continuous_snd.fst).inter
      (isClosed_eq (f.continuous.comp (he.continuous.comp continuous_fst))
        (he.continuous.comp continuous_snd))
  have hs : stripSet n c ×ˢ stripSet n c ⊆ Rᶜ ∪ Prod.fst ⁻¹' W :=
    fun p hp ↦ or_iff_not_imp_left.mpr fun h' ↦
      h _ hp.1 _ hp.2 (not_not.mp h').1 (not_not.mp h').2
  have ht := stripSet_compact n hc
  obtain ⟨U, V, hu, hv, hU, hV, hsub⟩ := generalized_tube_lemma ht ht
    (hr.isOpen_compl.union (ho.preimage continuous_fst)) hs
  obtain ⟨δ, hδ, hd⟩ := ht.exists_cthickening_subset_open (hu.inter hv) (subset_inter hU hV)
  refine ⟨_, ht.cthickening (r := δ), (self_subset_thickening hδ _).trans
    (thickening_subset_interior_cthickening _ _), fun x hx y hy hs' hxy ↦ ?_⟩
  exact (hsub (show (x, y) ∈ U ×ˢ V from ⟨(hd hx).1, (hd hy).2⟩)).resolve_left
    fun hr' ↦ hr' ⟨hs', hxy⟩

theorem bottom_patch {U : Set (Space n)} (ho : IsOpen U)
    (hs : ∀ s ∈ Icc 0 1, (s, 0, 0) ∈ U) :
    ∃ N : Set (Space n), IsCompact N ∧ N ⊆ U ∧ ∀ s ∈ Icc 0 1, (s, 0, 0) ∈ interior N := by
  let a (s : ℝ) : Space n := (s, 0, 0)
  have hb := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).image (show Continuous a by
    unfold a
    fun_prop)
  obtain ⟨δ, hδ, hd⟩ := hb.exists_cthickening_subset_open ho (image_subset_iff.mpr hs)
  exact ⟨_, hb.cthickening, hd, fun s h ↦ thickening_subset_interior_cthickening _ _
    (self_subset_thickening hδ _ (mem_image_of_mem a h))⟩

end TopologyByExample.FixedPointIndex.ChartStrip
