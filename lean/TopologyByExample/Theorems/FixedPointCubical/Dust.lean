/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Anchor
public import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Finding empty shells around a compact set

For a compact set whose coordinate projections have empty interior,
a dense set of radii gives cubes with empty boundaries. The closed
set of distances then leaves an annulus of positive thickness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Seam
open scoped Topology

variable {S V Q T : Set Pt} {σ : Signs} {F : Pt → Bit} {x y a : Pt} {t : ℝ}

variable {D : Set Pt} {r t : ℝ}

/-- Compactness and sparsity of all coordinate projections. -/
structure Dust (D : Set Pt) : Prop where
  compact : IsCompact D
  dense (i : Axis) : Dense ((fun z : Pt ↦ z i) '' D)ᶜ

namespace Dust

variable (h : Dust D)

include h

theorem radius (x : Pt) (ht : 0 < t) :
    ∃ r ∈ Ioo 0 t, r ∉ (fun z ↦ dist z x) '' D := by
  let f (i : Axis) (b : Bool) : ℝ ≃ₜ ℝ :=
    if b then Homeomorph.addLeft (x i) else
      (Homeomorph.neg ℝ).trans (Homeomorph.addLeft (x i))
  let U (i : Axis × Bool) := (f i.1 i.2) ⁻¹' ((fun z : Pt ↦ z i.1) '' D)ᶜ
  have ho (i : Axis × Bool) : IsOpen (U i) :=
    (h.compact.image (continuous_apply i.1)).isClosed.isOpen_compl.preimage
      (f i.1 i.2).continuous
  have hd := dense_iInter_of_isOpen ho fun i ↦
    (h.dense i.1).preimage (f i.1 i.2).isOpenMap
  obtain ⟨r, hr, hh⟩ := hd.inter_open_nonempty (Ioo 0 t) isOpen_Ioo (nonempty_Ioo.mpr ht)
  refine ⟨r, hr, ?_⟩
  rintro ⟨z, hz, he⟩
  change dist z x = r at he
  have hlt : dist z x < r := by
    apply (dist_pi_lt_iff hr.1).mpr
    intro i
    have hl := dist_le_pi_dist z x i
    rw [Real.dist_eq, he, abs_le] at hl
    have hp : z i ≠ x i + r := fun h' ↦ mem_iInter.mp hh (i, true) ⟨_, hz, h'⟩
    have hn : z i ≠ x i + -r := fun h' ↦ mem_iInter.mp hh (i, false) ⟨_, hz, h'⟩
    rw [Real.dist_eq, abs_lt]
    constructor <;> apply lt_of_le_of_ne <;> grind
  exact hlt.ne he

theorem annulus (x : Pt) (ht : 0 < t) :
    ∃ r R, 0 < r ∧ r < R ∧ R < t ∧
      ∀ z ∈ D, dist z x ∉ Icc r R := by
  obtain ⟨u, hu, hn⟩ := h.radius x ht
  have hc := (h.compact.image (continuous_id.dist (continuous_const (y := x)))).isClosed
  obtain ⟨ε, he, hs⟩ := Metric.isOpen_iff.mp hc.isOpen_compl _ hn
  obtain ⟨r, hr, hr'⟩ := exists_between (max_lt hu.1 (sub_lt_self _ he))
  obtain ⟨R, hR, hR'⟩ := exists_between (lt_min hu.2 (lt_add_of_pos_right _ he))
  refine ⟨r, R, (max_lt_iff.mp hr).1, hr'.trans hR, (lt_min_iff.mp hR').1, ?_⟩
  intro z hz hd
  have hb : dist z x ∈ ball u ε := by
    rw [mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [(max_lt_iff.mp hr).2, (lt_min_iff.mp hR').2, hd.1, hd.2]
  exact hs hb ⟨_, hz, rfl⟩

end Dust

end TopologyByExample.FixedPointIndex.Cubical
