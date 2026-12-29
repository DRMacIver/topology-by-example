/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointStripPlane

/-!
# A compact planar strip between two arcs

Use the first coordinate to parametrise the bottom edge and a
continuous height to describe the upper edge. The strip is compact
and is the image of a compact subset of the coordinate plane.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {c : ℝ → ℝ}

/-- The closed strip with lower edge at height zero. -/
@[expose] def stripSet (n : ℕ) (c : ℝ → ℝ) : Set (Space n) :=
  {x | x.1 ∈ Icc 0 1 ∧ x.2.1 ∈ Icc 0 (c x.1) ∧ x.2.2 = 0}

theorem stripSet_compact (n : ℕ) (hc : Continuous c) : IsCompact (stripSet n c) := by
  obtain ⟨M, hM⟩ := isCompact_Icc.exists_bound_of_continuousOn
    (s := Icc 0 1) hc.continuousOn
  let D : Set (Space n) := Icc 0 1 ×ˢ Icc 0 M ×ˢ {0}
  have hd : IsCompact D := isCompact_Icc.prod (isCompact_Icc.prod isCompact_singleton)
  suffices stripSet n c = D ∩ {x | x.2.1 ≤ c x.1} by
    rw [this]
    exact hd.inter_right (isClosed_le continuous_snd.fst (hc.comp continuous_fst))
  ext x
  constructor
  · rintro ⟨hx, hz, hw⟩
    exact ⟨⟨hx, ⟨hz.1, hz.2.trans ((le_abs_self _).trans (hM _ hx))⟩, hw⟩, hz.2⟩
  rintro ⟨⟨hx, hz, hw⟩, hu⟩
  exact ⟨hx, ⟨hz.1, hu⟩, hw⟩

theorem stripSet_bottom (n : ℕ) (h : ∀ s ∈ Icc 0 1, 0 ≤ c s)
    {s : ℝ} (hs : s ∈ Icc 0 1) : (s, 0, 0) ∈ stripSet n c :=
  ⟨hs, ⟨le_rfl, h s hs⟩, rfl⟩

/-- A compact parametrisation by the coordinate plane. -/
theorem stripSet_planar (n : ℕ) (hc : Continuous c) :
    ∃ C : Set (Fin 2 → ℝ), IsCompact C ∧ planar n '' C = stripSet n c := by
  let d := (LinearEquiv.finTwoArrow ℝ ℝ).toContinuousLinearEquiv
  let u (x : Space n) := d.symm (x.1, x.2.1)
  have hu : Continuous u := d.symm.continuous.comp (continuous_fst.prodMk continuous_snd.fst)
  have heq (x : Space n) (hx : x ∈ stripSet n c) : planar n (u x) = x := by
    have h : d (u x) = (x.1, x.2.1) := d.apply_symm_apply _
    have h₁ := congrArg Prod.fst h
    have h₂ := congrArg Prod.snd h
    exact Prod.ext h₁ (Prod.ext h₂ hx.2.2.symm)
  refine ⟨_, (stripSet_compact n hc).image hu, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    rwa [heq x hx]
  exact fun x hx ↦ ⟨_, mem_image_of_mem u hx, heq x hx⟩

theorem stripSet_in_plane {X : Type} (e : Space n → X) (hc : Continuous c) :
    e '' stripSet n c ⊆ range (plane e) := by
  obtain ⟨C, -, heq⟩ := stripSet_planar n hc
  rw [← heq, image_image]
  exact image_subset_range _ _

end TopologyByExample.FixedPointIndex.ChartStrip
