/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.SiteRetraction
public import TopologyByExample.Theorems.CoreCube.RowPattern
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.EmbeddingHeredity
import TopologyByExample.Operators.LeafBundle001
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import Mathlib.Tactic.NormNum

/-!
# Consequences of the dense base in a site extension

The base controls separability and path connectedness. Retraction onto
the row space passes on several obstructions, while the interval in the
image of the base supplies a nonconstant real-valued function.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CoreCube.SiteExtension

variable {A : Design} {Y : Type} [TopologicalSpace Y] (L : SiteExtension A Y)

include L

theorem pathConnectedSpace [PathConnectedSpace A.B] : PathConnectedSpace Y :=
  pathConnectedSpace_of_homotopyEquiv L.equivalence

theorem separableSpace [SeparableSpace A.B] : SeparableSpace Y := by
  have hd : DenseRange L.sectionMap := fun y ↦
    (L.specializes_proj y).mem_closed isClosed_closure (subset_closure (mem_range_self _))
  exact hd.separableSpace L.continuous_sectionMap

theorem not_hasIsolatedPoint (h : ¬HasIsolatedPoint (Bare A)) : ¬HasIsolatedPoint Y := by
  rintro ⟨y, hy⟩
  have he : L.i (L.r y) = y := (L.gen y).mem_open hy rfl
  have hp : L.i ⁻¹' {y} = {L.r y} := by
    ext b
    exact ⟨fun hb ↦ L.emb.injective ((show L.i b = y from hb).trans he.symm),
      fun hb ↦ (congrArg L.i (show b = L.r y from hb)).trans he⟩
  exact h ⟨L.r y, hp ▸ hy.preimage L.emb.continuous⟩

theorem not_stronglyConnected (h : RowPattern A) : ¬StronglyConnectedSpace Y := by
  intro hc
  obtain ⟨t, ht, hi⟩ := h.interval
  obtain ⟨a, _, ha⟩ := hi (show (1 / 2 : ℝ) ∈ Ioo 0 1 from ⟨by norm_num, by norm_num⟩)
  obtain ⟨b, _, hb⟩ := hi (show (1 / 3 : ℝ) ∈ Ioo 0 1 from ⟨by norm_num, by norm_num⟩)
  have he : t (L.proj (L.sectionMap a)) = t (L.proj (L.sectionMap b)) :=
    hc.apply_eq_apply ⟨_, ht.comp L.continuous_proj⟩ (L.sectionMap a) (L.sectionMap b)
  rw [L.left_proj, L.left_proj, ha, hb] at he
  norm_num at he

theorem not_dSpace (h : ¬DSpace (Bare A)) : ¬DSpace Y :=
  fun _ ↦ h (dSpace_of_retract L.i L.r L.emb.continuous L.cont L.left)

theorem not_hasCountableDispersionSet (h : ¬HasCountableDispersionSet (Bare A)) :
    ¬HasCountableDispersionSet Y :=
  fun _ ↦ h (hasCountableDispersionSet_of_injective L.emb.injective L.emb.continuous)

end TopologyByExample.CoreCube.SiteExtension
