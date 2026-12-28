/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Density
public import TopologyByExample.Theorems.NormalSurface.Normality
public import TopologyByExample.Theorems.SparseTwin004
public import Mathlib.Analysis.Convex.PathConnected

/-!
# The resulting connected surface

Any two points belong to a common plane chart, and every Lindelöf
subspace lies in one such chart. The entire surface requires uncountably
many charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open SpecialAronszajn Cardinal Filter Topology

namespace Plan

variable (e : Plan)

-- Point has a different topology for each enumeration, with no preferred global instance.
set_option linter.concreteInstances false

variable [t : TopologicalSpace Point] (h : t = e.space)

include h

theorem hausdorff : T2Space Point := (e.embedding h).t2Space

/-- Every chart identifies its domain with the real plane. -/
def plane (i : Stage) : (e.row i).domain ≃ₜ (Fin 2 → ℝ) :=
  ((e.coordinates h i).trans
    ((Homeomorph.refl ℝ).prodCongr (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one))).trans
      Homeomorph.finTwoArrow.symm

theorem local_plane (p : Point) :
    ∃ U : Set Point, IsOpen U ∧ p ∈ U ∧ Nonempty (U ≃ₜ (Fin 2 → ℝ)) :=
  ⟨_, e.isOpen_domain h (e.rank p.x), e.covers p, ⟨e.plane h _⟩⟩

theorem paths : PathConnectedSpace Point := by
  refine ⟨⟨⟨0, 0⟩⟩, fun p q ↦ ?_⟩
  obtain ⟨i, hi⟩ := e.bounded_domain h (Set.finite_singleton q |>.insert p).isCompact.isLindelof
  let a : (e.row i).domain := ⟨p, hi (mem_insert _ _)⟩
  let b : (e.row i).domain := ⟨q, hi (mem_insert_of_mem _ (mem_singleton _))⟩
  have hij := (PathConnectedSpace.joined (e.plane h i a) (e.plane h i b)).map
    (e.plane h i).symm.continuous
  rw [Homeomorph.symm_apply_apply, Homeomorph.symm_apply_apply] at hij
  exact hij.map continuous_subtypeVal

end Plan

end TopologyByExample.NormalSurface
