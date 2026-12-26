/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnstablePoint
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.CompactOpen

/-!
# The topology on the path components of a punctured space

Small deformations give a continuous inverse on path components with
their quotient topologies. They also identify the compact-open mapping
spaces into every totally path disconnected target.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.UnstablePoint

variable {X : Type*} [MetricSpace X] {a : X}

/-- Points of the puncture joined in the ambient space are joined in the puncture.
One corrects the path by a map fixing its two endpoints. -/
theorem SmallPushes.joined (h : SmallPushes a) {x y : ↥({a}ᶜ : Set X)}
    (hxy : Joined x.val y.val) : Joined x y := by
  have ha : a ∈ ({x.val, y.val} : Set X)ᶜ := by
    rintro (hx | hy)
    · exact x.property (Eq.symm hx)
    exact y.property (Eq.symm hy)
  obtain ⟨H, hH, -, -, hm, hf⟩ :=
    h.localize ((finite_singleton y.val).insert x.val).isClosed.isOpen_compl ha zero_lt_one
  let g : X → ↥({a}ᶜ : Set X) := fun z ↦ ⟨H (z, 1), hm z⟩
  have hg : Continuous g := (hH.comp (continuous_id.prodMk continuous_const)).subtype_mk _
  have hx : g x = x := Subtype.ext (hf x (not_not.mpr (mem_insert _ _)) 1)
  have hy : g y = y := Subtype.ext (hf y (not_not.mpr (mem_insert_of_mem _ rfl)) 1)
  exact hx ▸ hy ▸ hxy.map hg

/-- An endpoint of a small push and the inclusion are inverse up to pointwise paths.
The choice of the return paths need not be continuous. -/
theorem SmallPushes.pathReturn (h : SmallPushes a) :
    ∃ g : C(X, ↥({a}ᶜ : Set X)), (∀ x, Joined x (g x).val) ∧ ∀ y, Joined y (g y.val) := by
  obtain ⟨H, hH, hz, -, hm⟩ := h 1 zero_lt_one
  let g : C(X, ↥({a}ᶜ : Set X)) := ⟨fun x ↦ ⟨H (x, 1), hm x⟩,
    (hH.comp (continuous_id.prodMk continuous_const)).subtype_mk _⟩
  have hj (x : X) : Joined x (g x).val :=
    ⟨⟨⟨fun t ↦ H (x, t), hH.comp (continuous_const.prodMk continuous_id)⟩, hz x, rfl⟩⟩
  exact ⟨g, hj, fun y ↦ h.joined (hj y)⟩

private def pathMap {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z] (f : C(Y, Z)) :
    C(ZerothHomotopy Y, ZerothHomotopy Z) where
  toFun := ZerothHomotopy.lift (fun x ↦ ZerothHomotopy.mk (f x))
    fun _ _ p ↦ ZerothHomotopy.sound (p.map f.continuous)
  continuous_toFun := ZerothHomotopy.isQuotientMap_mk.continuous_iff.mpr
    (ZerothHomotopy.isQuotientMap_mk.continuous.comp f.continuous)

/-- The inclusion induces a homeomorphism of path component spaces with the
quotient topologies. -/
theorem SmallPushes.zerothHomotopy (h : SmallPushes a) :
    ∃ e : ZerothHomotopy ↥({a}ᶜ : Set X) ≃ₜ ZerothHomotopy X,
      ∀ x, e (ZerothHomotopy.mk x) = ZerothHomotopy.mk x.val := by
  obtain ⟨g, hx, hy⟩ := h.pathReturn
  let i := subtypeVal ({a}ᶜ : Set X)
  refine ⟨⟨⟨pathMap i, pathMap g, ?_, ?_⟩, (pathMap i).continuous,
    (pathMap g).continuous⟩, fun _ ↦ rfl⟩
  · refine ZerothHomotopy.rec ?_
    exact fun y ↦ (ZerothHomotopy.sound (hy y).somePath).symm
  · refine ZerothHomotopy.rec ?_
    exact fun x ↦ (ZerothHomotopy.sound (hx x).somePath).symm

/-- Restriction to the puncture is a homeomorphism on compact-open mapping
spaces with totally path disconnected target. In particular every map into
such a target extends uniquely across the missing point. -/
theorem SmallPushes.restriction (h : SmallPushes a) (D : Type*) [TopologicalSpace D]
    [TotallyPathDisconnectedSpace D] :
    ∃ e : C(X, D) ≃ₜ C(↥({a}ᶜ : Set X), D), ∀ f y, e f y = f y.val := by
  obtain ⟨g, hx, hy⟩ := h.pathReturn
  let i := subtypeVal ({a}ᶜ : Set X)
  refine ⟨⟨⟨fun f ↦ f.comp i, fun f ↦ f.comp g, ?_, ?_⟩,
    continuous_precomp i, continuous_precomp g⟩, fun _ _ ↦ rfl⟩
  · exact fun f ↦ ContinuousMap.ext fun x ↦
      TotallyPathDisconnectedSpace.eq_of_joined _ _ ((hx x).symm.map f.continuous)
  · exact fun f ↦ ContinuousMap.ext fun y ↦
      TotallyPathDisconnectedSpace.eq_of_joined _ _ ((hy y).symm.map f.continuous)

end TopologyByExample.UnstablePoint
