/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CellularFamilies
public import TopologyByExample.Theorems.BanachCK.DisjointWeights
public import TopologyByExample.Theorems.BanachCK.WeightedPullback

/-!
# Isometric interpolation on cellular families

Each indexed disjoint family of nonempty open sets in a locally compact
Hausdorff space supplies a set of points where functions vanishing at
infinity interpolate all vector-valued null families. The interpolation
operator is linear and isometric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set OnePoint
open scoped ZeroAtInfty

namespace TopologyByExample.HasCellularFamily

open BanachCK

variable {X I : Type*} [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]

/-- A cellular family gives a disjoint system of weights on the compactification,
all vanishing at infinity and attaining one on distinct points of X. -/
theorem exists_disjointWeights (h : HasCellularFamily X I) :
    ∃ (w : DisjointWeights (OnePoint X) I) (x : I ↪ X),
      (∀ i, w.weight i ∞ = 0) ∧ ∀ i, w.weight i (x i) = 1 := by
  obtain ⟨U, ho, hn, hd⟩ := h
  let V (i : I) := ((↑) : X → OnePoint X) '' U i
  have hv : Pairwise fun i j ↦ Disjoint (V i) (V j) :=
    fun _ _ h ↦ disjoint_image_of_injective coe_injective (hd h)
  obtain ⟨w, hw⟩ := DisjointWeights.exists_of_disjoint (fun i ↦
    isOpen_image_coe.mpr (ho i)) (fun i ↦ (hn i).image _) hv
  have h0 (i) : w.weight i ∞ = 0 := hw i _ infty_notMem_image_coe
  have hx (i : I) : ∃ x : X, w.weight i x = 1 := by
    obtain ⟨y, hy⟩ := w.reaches i
    have he : y ≠ ∞ := fun h ↦ one_ne_zero (hy.symm.trans (h.symm ▸ h0 i))
    obtain ⟨x, rfl⟩ := ne_infty_iff_exists.mp he
    exact ⟨x, hy⟩
  choose x hx using hx
  have hi : Injective x := by
    intro i j he
    exact w.disjoint ((hx i).trans_ne one_ne_zero)
      ((congrArg (fun z : X ↦ w.weight j z) he).trans (hx j) |>.trans_ne one_ne_zero)
  exact ⟨w, ⟨x, hi⟩, h0, hx⟩

variable [TopologicalSpace I] [DiscreteTopology I]
  (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Isometric linear interpolation, with the interpolating points in X. -/
theorem exists_interpolation (h : HasCellularFamily X I) :
    ∃ (T : C₀(I, E) →ₗᵢ[ℝ] C₀(X, E)) (x : I ↪ X), ∀ f i, T f (x i) = f i := by
  obtain ⟨w, x, h0, hx⟩ := h.exists_disjointWeights
  have hz (f : C₀(I, E)) : w.isometry f ∞ = 0 := w.combine_zero f h0
  refine ⟨C0.ofBasedIsometry w.isometry hz, x, fun f i ↦ ?_⟩
  change w.combine f (x i) - w.isometry f ∞ = _
  rw [hz, sub_zero, w.combine_eq _ ((hx i).trans_ne one_ne_zero), hx, one_smul]

/-- An isometric copy of the full c₀ sum, also for incomplete coefficient spaces. -/
theorem nonempty_linearIsometry (h : HasCellularFamily X I) :
    Nonempty (C₀(I, E) →ₗᵢ[ℝ] C₀(X, E)) := by
  obtain ⟨T, -⟩ := h.exists_interpolation E
  exact ⟨T⟩

end TopologyByExample.HasCellularFamily
