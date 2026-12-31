/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Local.Select
import Mathlib.Analysis.Convex.Topology

/-!
# Open intervals accessible from an attaching map

To access an interval of an edge one needs nonconstant lifted paths
in arbitrarily small subintervals. A single lifted path with distinct
endpoints already gives this property between those endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {X S : Type} [TopologicalSpace X] [TopologicalSpace S]

/-- A varying path of edge parameters in U, lifted through w. -/
def Runs (e : C(ℝ, X)) (w : C(S, X)) (U : Set ℝ) : Prop :=
  ∃ (b : C(I, ℝ)) (s : C(I, S)), b 0 ≠ b 1 ∧
    (∀ t, b t ∈ U) ∧ ∀ t, w (s t) = e (b t)

/-- Open part of the edge with nonconstant lifts in every neighbourhood. -/
def reach (e : C(ℝ, X)) (w : C(S, X)) : Set ℝ :=
  Ioo 0 1 ∩ interior {x | ∀ U ∈ 𝓝 x, Runs e w U}

variable {e : C(ℝ, X)} {w : C(S, X)} {U : Set ℝ}

theorem open_reach (e : C(ℝ, X)) (w : C(S, X)) : IsOpen (reach e w) :=
  isOpen_Ioo.inter isOpen_interior

theorem runs_of_mem {x : ℝ} (h : x ∈ reach e w) (hu : U ∈ 𝓝 x) : Runs e w U :=
  (show ∀ V ∈ 𝓝 x, Runs e w V from interior_subset h.2) U hu

theorem Runs.oriented (h : Runs e w U) :
    ∃ (b : C(I, ℝ)) (s : C(I, S)), b 0 < b 1 ∧
      (∀ t, b t ∈ U) ∧ ∀ t, w (s t) = e (b t) := by
  obtain ⟨b, s, he, hb, hs⟩ := h
  rcases he.lt_or_gt with he | he
  · exact ⟨b, s, he, hb, hs⟩
  let d : C(I, I) := ⟨unitInterval.symm, by fun_prop⟩
  exact ⟨b.comp d, s.comp d, by simpa [d] using he, fun t ↦ hb _, fun t ↦ hs _⟩

theorem Runs.reached (h : Runs e w U) (hu : U ⊆ Ioo 0 1) :
    (U ∩ reach e w).Nonempty := by
  obtain ⟨b, s, he, hb, hs⟩ := h.oriented
  have hr : Ioo (b 0) (b 1) ⊆ range b := by
    exact Ioo_subset_Icc_self.trans
      ((isPreconnected_range b.continuous).ordConnected.out (mem_range_self _) (mem_range_self _))
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hn : (range b).Nontrivial := ⟨_, mem_range_self 0, _, mem_range_self 1, he.ne⟩
  have h : Ioo (b 0) (b 1) ⊆ {x | ∀ V ∈ 𝓝 x, Runs e w V} := by
    intro x hx V hV
    obtain ⟨d, hd, hv⟩ := varying_path hn (hr hx) hV
    exact ⟨b.comp d, s.comp d, hd, hv, fun t ↦ hs _⟩
  obtain ⟨x, hx⟩ := nonempty_Ioo.mpr he
  have hx' := range_subset_iff.mpr hb (hr hx)
  exact ⟨x, hx', hu hx', interior_maximal h isOpen_Ioo hx⟩

end TopologyByExample.FixedPointIndex
