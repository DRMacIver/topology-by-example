/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumFreeProduct
public import TopologyByExample.Spaces.BlowUp.BlowHandleSpace
import TopologyByExample.Theorems.SparseTwin013
import TopologyByExample.Spaces.CWManifoldBase

/-!
# Fundamental groups after adding a sphere product and blowing up

A connected sum with a product of two positive-dimensional spheres adds
their product group as a free factor. Blowing up the top cell of the
connecting cylinder preserves this group. In particular, if the first
sphere is a circle, one free generator is added.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open scoped Monoid.Coprod

namespace TopologyByExample.BlowUp.Handle

open CWComplexes CWManifolds

variable {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X] [PreconnectedSpace X]
    [HomogeneousSpace X] {m k l : ℕ} {b : Ball X (m + 1)}

/-- The fundamental group is the free product of those of the two original manifolds. -/
theorem freeProduct (h : Handle b k l) (hm : 1 ≤ m) (z : h.T) (x : X)
    (y : EuclSphere k × EuclSphere l) :
    Nonempty (FundamentalGroup h.T z ≃*
      (FundamentalGroup X x ∗ FundamentalGroup (EuclSphere k × EuclSphere l) y)) := by
  have := h.compact_sum
  have := h.path_sum
  have := h.path
  have := h.exterior_path
  have : PathConnectedSpace (CWConnectedSum.axes k l) := by
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' h.first
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' h.second
    exact CWConnectedSum.axes_path i j
  obtain ⟨g⟩ := CWConnectedSum.fundamentalGroup h.a (CWConnectedSum.productAttach k l)
    (by rw [h.dim]; omega) (down h.c z) x y
  exact ⟨(BlowUp.fundamentalGroup h.c h.chart_sum hm z).trans g⟩

/-- Pairing the circle with a sphere in complementary dimension adds one free generator. -/
theorem circle (h : Handle b 1 l) (hm : 1 ≤ m) (z : h.T) (x : X) (t : Circle) :
    Nonempty (FundamentalGroup h.T z ≃* (FundamentalGroup X x ∗ FundamentalGroup Circle t)) := by
  have : SimplyConnectedSpace (EuclSphere l) := by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' (show 2 ≤ l by have := h.dim; omega)
    exact euclSphere_simplyConnected j
  let s := euclSphereSouthPole l
  let e := circleHomeomorphEuclSphereOne
  obtain ⟨f⟩ := h.freeProduct hm z x (e t, s)
  let g := (fundamentalGroupProdMulEquivOfSimplyConnected (e t) s).trans
    (fundamentalGroupMulEquivOfHomeomorph e t).symm
  exact ⟨f.trans ((MulEquiv.refl _).coprodCongr g)⟩

end TopologyByExample.BlowUp.Handle
