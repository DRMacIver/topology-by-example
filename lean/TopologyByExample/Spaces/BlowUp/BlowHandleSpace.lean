/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowHandle
public import TopologyByExample.Spaces.CWConnectedSumProductHomology
public import TopologyByExample.Spaces.CWConnectedSumFundamentalGroup
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.LeafBundle024
import TopologyByExample.Theorems.HalfLineCharts
import TopologyByExample.Spaces.BlowUp.BlowPi

/-!
# The blown-up connected sum as a compact manifold

The charts and finite cell decompositions survive both modifications.
The two coordinate spheres remain retracts because the second end
avoids the center of the blow-up. In particular the space admits a
fixed-point-free self-map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function Topology

namespace TopologyByExample.BlowUp.Handle

open CWComplexes LocalModels

variable {X : Type} [TopologicalSpace X] {m k l : ℕ} {b : Ball X (m + 1)} (h : Handle b k l)

/-- Projection to the first coordinate sphere. -/
@[expose] def project : C(h.T, EuclSphere k) :=
  (CWConnectedSum.projection h.a).comp (down h.c)

/-- The first sphere in the second end lifts over the blow-up. -/
@[expose] def sectionMap : C(EuclSphere k, h.T) := h.lift.comp (CWConnectedSum.firstAxis k l)

theorem left_inverse : LeftInverse h.project h.sectionMap := fun _ ↦ rfl

/-- Antipodes on the first sphere retract give a fixed-point-free map. -/
theorem no_fixed : ¬FixedPointProperty h.T := by
  intro hf
  let f : C(EuclSphere k, EuclSphere k) :=
    ⟨fun x ↦ ⟨-x.val, by simp⟩, by fun_prop⟩
  obtain ⟨x, hx⟩ := hf.out _ (h.sectionMap.comp (f.comp h.project)).continuous
  have he : f (h.project x) = h.project x :=
    (h.left_inverse _).symm.trans (congrArg h.project hx)
  have ha : -(h.project x).val = (h.project x).val := congrArg Subtype.val he
  apply ne_zero_of_mem_unit_sphere (h.project x)
  ext i
  exact CharZero.eq_neg_self_iff.mp (congrArg (fun v ↦ v i) ha).symm

theorem nonempty : Nonempty h.T := ⟨h.lift (CWConnectedSum.poles k l)⟩

theorem cw [T2Space X] : CWComplexSpace h.T := exists_cw h.outside

theorem compact_sum [CompactSpace X] : CompactSpace h.C :=
  CWConnectedSum.compact h.a (CWConnectedSum.productAttach k l)

theorem compact [CompactSpace X] : CompactSpace h.T := by
  have := h.compact_sum
  exact inferInstance

theorem not_aspherical [T2Space X] [CompactSpace X] (hm : 1 ≤ m) : ¬AsphericalSpace h.T := by
  have := h.cw
  have := h.compact_sum
  exact BlowUp.not_aspherical h.c hm

theorem sphere_product_homogeneous : HomogeneousSpace (EuclSphere k × EuclSphere l) := by
  have := euclSphere_homogeneous k
  have := euclSphere_homogeneous l
  exact PolishSpaces.prod_homogeneous

variable [T2Space X] [CompactSpace X] [HomogeneousSpace X]

theorem chart_sum (x : h.C) : At x (Fin (2 * (m + 1)) → ℝ) := by
  have := sphere_product_homogeneous (k := k) (l := l)
  rw [← h.dim]
  exact (CWConnectedSum.charts h.a (CWConnectedSum.productAttach k l)).out x

theorem chart (x : h.T) : At x (Fin (2 * (m + 1)) → ℝ) := by
  have := h.compact_sum
  exact real_chart h.c h.chart_sum x

theorem manifold : Manifold false h.T := by
  have := h.compact
  have := h.cw
  have := cw_compact_metrizable (X := h.T)
  have := h.compact_sum
  exact LocalModels.manifold (fixed_space h.c h.chart_sum)

variable [PreconnectedSpace X]

omit [CompactSpace X] in
include h in
theorem exterior_path : PathConnectedSpace (exterior b) := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' h.second
  have : LocallyPathConnectedSpace X :=
    (CWConnectedSum.charts_of_open_cell h.a).locally_path_connected
  have : PathConnectedSpace ({h.a.center}ᶜ : Set X) := by
    rw [h.center]
    have hp := (isPathConnected_iff_pathConnectedSpace.mpr (inter_connected b)).nonempty
    exact isPathConnected_iff_pathConnectedSpace.mp
      ((isOpen_centre b).isConnected_iff_isPathConnected.mp
        ⟨hp.mono inter_subset_right, preconnected_punctured b⟩)
  exact pathConnectedSpace_of_homotopyEquiv
    (CellAttach.puncturedHomotopyEquiv (k := k + j) h.a).symm

omit [HomogeneousSpace X] [PreconnectedSpace X] in
private theorem sum_path_of_two {Y : Type} [TopologicalSpace Y] [T2Space Y] [CompactSpace Y]
    {A : Set X} {B : Set Y} [PathConnectedSpace A] [PathConnectedSpace B] {d : ℕ}
    (a : CellAttach X A d) (c : CellAttach Y B d) (hd : 2 ≤ d) :
    PathConnectedSpace (CWConnectedSum.Space a c) := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hd
  exact CWConnectedSum.pathConnected a c

theorem path_sum : PathConnectedSpace h.C := by
  have := h.exterior_path
  have : PathConnectedSpace (CWConnectedSum.axes k l) := by
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' h.first
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' h.second
    exact CWConnectedSum.axes_path i j
  exact sum_path_of_two h.a (CWConnectedSum.productAttach k l) (by rw [h.dim]; omega)

theorem connected : PreconnectedSpace h.T := by
  have := h.compact_sum
  have := h.path_sum
  exact connected_blow h.c

theorem path : PathConnectedSpace h.T := by
  have := h.cw
  have := h.connected
  have := h.nonempty
  exact cw_connected_nonempty_pathConnected

theorem homogeneous : HomogeneousSpace h.T := by
  have := h.connected
  have := h.compact_sum
  exact LocalModels.homogeneous (fixed_space h.c h.chart_sum)

end TopologyByExample.BlowUp.Handle
