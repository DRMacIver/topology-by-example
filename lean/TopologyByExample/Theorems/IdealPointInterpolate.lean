/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin042
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Interpolation between two values in a topological group

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample

namespace GroupProduct

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Send a point to one value and a disjoint closed set to another. -/
def Separate (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (a b : Y) : Prop :=
  ∀ x : X, ∀ K : Set X, IsClosed K → x ∉ K → ∃ f : C(X, Y), f x = a ∧ EqOn f (fun _ ↦ b) K

theorem by_path [CompletelyRegularSpace X] {a b : Y} (h : Joined a b) :
    Separate X Y a b := by
  obtain ⟨p⟩ := h
  intro x K hc hx
  obtain ⟨u, hu, h0, h1⟩ := CompletelyRegularSpace.completely_regular x K hc hx
  exact ⟨⟨p ∘ u, p.continuous.comp hu⟩, (congrArg p h0).trans p.source,
    fun _ hy ↦ (congrArg p (h1 hy)).trans p.target⟩

theorem by_clopen [h : ZeroDimensionalSpace X] (a b : Y) : Separate X Y a b := by
  classical
  intro x K hc hx
  obtain ⟨V, ⟨hv, hm⟩, hs⟩ :=
    (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp h x).mem_iff.mp
      (hc.isOpen_compl.mem_nhds hx)
  refine ⟨⟨V.piecewise (fun _ ↦ a) (fun _ ↦ b), continuous_piecewise
    (by simp [isClopen_iff_frontier_eq_empty.mp hv]) continuousOn_const continuousOn_const⟩,
    piecewise_eq_of_mem V (fun _ ↦ a) (fun _ ↦ b) hm, fun y hy ↦ ?_⟩
  exact piecewise_eq_of_notMem V (fun _ ↦ a) (fun _ ↦ b) (show y ∉ V from fun h ↦ hs h hy)

variable [AddGroup Y] [IsTopologicalAddGroup Y]

/-- Translate a fibre by an amount depending continuously on its index. -/
def shear (f : C(X, Y)) : X × Y ≃ₜ X × Y where
  toFun p := (p.1, p.2 + f p.1)
  invFun p := (p.1, p.2 - f p.1)
  left_inv _ := Prod.ext rfl (add_sub_cancel_right _ _)
  right_inv _ := Prod.ext rfl (sub_add_cancel _ _)
  continuous_toFun := continuous_fst.prodMk (continuous_snd.add (f.continuous.comp continuous_fst))
  continuous_invFun := continuous_fst.prodMk (continuous_snd.sub (f.continuous.comp continuous_fst))

end GroupProduct

end TopologyByExample
