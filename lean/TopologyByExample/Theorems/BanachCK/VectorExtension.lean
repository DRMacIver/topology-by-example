/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.ClampMap
public import Mathlib.Topology.ContinuousMap.Algebra
public import Mathlib.Topology.Compactness.Paracompact
import TopologyByExample.Theorems.Banach.BartleGraves
import TopologyByExample.Theorems.Banach.Shrinking.Extension

/-!
# Norm-preserving extension for Banach-valued functions on compacta

For any embedding of a compact space into a compact Hausdorff space,
Banach-valued functions admit extensions preserving their suprema of
norms. One can choose all extensions simultaneously by a continuous
homogeneous map. First use Michael's selection theorem to prove
surjectivity of restriction, then Bartle–Graves to obtain a continuous
homogeneous choice and finally truncate the values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Metric Topology

namespace TopologyByExample.BanachCK

open Banach

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {X Y : Type*} [TopologicalSpace X] [T2Space X] [TopologicalSpace Y]

/-- Restriction along a closed embedding into a paracompact Hausdorff space
is surjective on continuous Banach-valued functions. -/
theorem surjective_compCLM_of_isClosedEmbedding [ParacompactSpace X]
    {e : C(Y, X)} (he : IsClosedEmbedding e) : Surjective (ContinuousMap.compCLM ℝ E e) := by
  intro f
  obtain ⟨g, hg, hm⟩ := exists_extension_of_isClosedEmbedding he f.continuous
  exact ⟨⟨g, hg⟩, ContinuousMap.ext hm⟩

variable [CompactSpace X] [CompactSpace Y] {e : Y → X}

/-- A homogeneous, continuous and norm-preserving extension operator on
Banach-valued functions. The operator need not be linear. -/
theorem exists_homogeneous_extension (he : Continuous e) (hi : Injective e) :
    ∃ s : C(Y, E) → C(X, E), Continuous s ∧ (∀ (r : ℝ) f, s (r • f) = r • s f) ∧
      (∀ f, ‖s f‖ = ‖f‖) ∧ ∀ f y, s f (e y) = f y := by
  let i : C(Y, X) := ⟨e, he⟩
  obtain ⟨s, hs, hr, hm, -⟩ := exists_continuous_homogeneous_section
    (ContinuousMap.compCLM ℝ E i) (surjective_compCLM_of_isClosedEmbedding E
      (he.isClosedEmbedding hi))
  have h (f : C(Y, E)) (y : Y) : s f (e y) = f y := DFunLike.congr_fun (hr f) y
  exact ⟨clampExtension s, continuous_clampExtension hs, clampExtension_smul hm,
    norm_clampExtension h, clampExtension_extend h⟩

/-- Every closed ball maps onto the corresponding closed ball by restriction. -/
theorem image_compCLM_closedBall {i : C(Y, X)} (hi : Injective i) (f : C(X, E)) (r : ℝ) :
    ContinuousMap.compCLM ℝ E i '' closedBall f r =
      closedBall (ContinuousMap.compCLM ℝ E i f) r := by
  let q := ContinuousMap.compCLM ℝ E i
  apply Set.Subset.antisymm
  · rintro _ ⟨g, hg, rfl⟩
    exact (ContinuousMap.dist_le (dist_nonneg.trans (mem_closedBall.mp hg))).mpr fun y ↦
      (ContinuousMap.dist_apply_le_dist (i y)).trans (mem_closedBall.mp hg)
  intro g hg
  obtain ⟨s, -, -, hn, hr⟩ := exists_homogeneous_extension E i.continuous hi
  refine ⟨s (g - q f) + f, mem_closedBall.mpr ?_, ?_⟩
  · rw [dist_eq_norm, add_sub_cancel_right, hn, ← dist_eq_norm]
    exact mem_closedBall.mp hg
  have h : q (s (g - q f)) = g - q f := ContinuousMap.ext (hr _)
  change q _ = _
  rw [map_add, h, sub_add_cancel]

end TopologyByExample.BanachCK
