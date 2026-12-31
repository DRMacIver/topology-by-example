/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceLevelLoop
public import TopologyByExample.Theorems.SurfaceWindow
import Mathlib.Tactic.Linarith

/-!
# Compact arcs in a straightened level

Use finitely many adapted charts to cover the curve by middle
portions of horizontal arcs. Each arc has a little room beyond its
right endpoint to supply an omitted angle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Complex Metric

variable {X : Type*} [TopologicalSpace X]

/-- A compact horizontal interval in a chart adapted to a level,
together with a smaller interval in its interior. -/
structure LevelArc (A : Atlas X) (f : X → ℝ) (W : Set X) where
  /-- An adapted chart. -/
  e : Chart X
  /-- Radial coordinate. -/
  adapted : A.Adapted f e
  /-- The level is its horizontal axis. -/
  flat : Flat W e
  /-- The intervals. -/
  w : Window
  /-- The closed interval fits in the chart. -/
  track : ∀ t ∈ Icc w.a w.d, (t : ℂ) ∈ e.target
  /-- There is a further point of the level in the chart. -/
  extra : ∃ t : ℝ, w.d < t ∧ (t : ℂ) ∈ e.target

namespace LevelArc

variable {A : Atlas X} {f : X → ℝ} {W : Set X} (P : LevelArc A f W)

/-- The horizontal parametrization of the arc. -/
def point (t : ℝ) := P.e.symm t

/-- The compact arc. -/
def arc := P.point '' Icc P.w.a P.w.d

/-- The open strip around the middle part of the arc. -/
def strip := P.e.source ∩ (Complex.re ∘ P.e) ⁻¹' Ioo P.w.b P.w.c

theorem chart_point {t : ℝ} (ht : t ∈ Icc P.w.a P.w.d) :
    P.e (P.point t) = (t : ℂ) := P.e.right_inv (P.track t ht)

theorem cont : ContinuousOn P.point (Icc P.w.a P.w.d) :=
  P.e.continuousOn_symm.comp continuous_ofReal.continuousOn (fun t ht ↦ P.track t ht)

theorem inj : InjOn P.point (Icc P.w.a P.w.d) := by
  intro s hs t ht he
  exact ofReal_injective (P.e.symm.injOn (P.track s hs) (P.track t ht) he)

theorem compact : IsCompact P.arc := isCompact_Icc.image_of_continuousOn P.cont

theorem source : P.arc ⊆ P.e.source :=
  image_subset_iff.mpr fun t ht ↦ P.e.map_target (P.track t ht)

theorem sub : P.arc ⊆ W :=
  image_subset_iff.mpr fun t ht ↦ P.flat.on_axis (P.track t ht)

theorem mem_arc {x : X} (hx : x ∈ W) (he : x ∈ P.e.source)
    (ht : (P.e x).re ∈ Icc P.w.a P.w.d) : x ∈ P.arc := by
  exact ⟨_, ht, by unfold point; rw [P.flat.real hx he, P.e.left_inv he]⟩

theorem open_strip : IsOpen P.strip := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  exact inter_mem (P.e.open_source.mem_nhds hx.1)
    ((continuous_re.continuousAt.comp (P.e.continuousAt hx.1)) (isOpen_Ioo.mem_nhds hx.2))

theorem arc_of_strip {x : X} (hx : x ∈ W) (hs : x ∈ P.strip) : x ∈ P.arc :=
  P.mem_arc hx hs.1 ⟨(P.w.ab.trans hs.2.1).le, (hs.2.2.trans P.w.cd).le⟩

theorem cover (h : A.Level f W) (hk : IsCompact W) :
    ∃ F : Set (LevelArc A f W), F.Finite ∧ W ⊆ ⋃ P ∈ F, P.strip := by
  have hs : W ⊆ ⋃ P : LevelArc A f W, P.strip := by
    intro x hx
    obtain ⟨e, he, ha, hf⟩ := h x hx
    let t := (e x).re
    have hn : ofReal ⁻¹' e.target ∈ 𝓝 t := by
      apply continuous_ofReal.continuousAt.preimage_mem_nhds
      rw [show (t : ℂ) = e x from hf.real hx he]
      exact e.open_target.mem_nhds (e.map_source he)
    obtain ⟨r, hr, hsub⟩ := nhds_basis_closedBall.mem_iff.mp hn
    rw [Real.closedBall_eq_Icc] at hsub
    let w : Window := ⟨t - r, t - r/2, t + r/3, t + r/2, by linarith, by linarith, by linarith⟩
    have ht : Icc w.a w.d ⊆ Icc (t-r) (t+r) :=
      Icc_subset_Icc le_rfl (show t + r/2 ≤ t+r by linarith)
    have hu : ∃ u : ℝ, w.d < u ∧ (u : ℂ) ∈ e.target :=
      ⟨t+r, show t + r/2 < t+r by linarith, hsub (right_mem_Icc.mpr (by linarith))⟩
    let Q : LevelArc A f W := ⟨e, ha, hf, w, fun _ hy ↦ hsub (ht hy), hu⟩
    exact mem_iUnion.mpr ⟨Q, he, show t ∈ Ioo (t-r/2) (t+r/3) from
      ⟨by linarith, by linarith⟩⟩
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover _ (fun Q ↦ Q.open_strip) hs
  exact ⟨F, F.finite_toSet, hF⟩

end LevelArc

end TopologyByExample.FixedPointIndex.Surface
