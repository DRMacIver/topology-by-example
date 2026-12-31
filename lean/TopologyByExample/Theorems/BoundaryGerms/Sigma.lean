/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Kernel
public import TopologyByExample.Theorems.BoundaryGerms.Discrete
import Mathlib.Tactic.TypeStar

/-!
# Failure of σ-discreteness under the common closure condition

A continuous coordinate injection into a Polish space
satisfying the common closure condition prevents a countable
cover by discrete sets whenever its domain is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Coordinates

open UltrafilterRows

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [PolishSpace Y] {e : X → Y}

theorem not_sigma_discrete [Uncountable X] (h : CommonClosure e)
    (hi : Injective e) (he : Continuous e) : ¬ SigmaDiscreteSpace X := by
  intro hσ
  obtain ⟨K, hk, hn, hp, hd⟩ := kernel hi
  have : PolishSpace K := hk.isGδ.polishSpace
  have hc : Continuous (K.restrictPreimage e) :=
    (he.comp continuous_subtypeVal).subtype_mk _
  exact dense_case (restriction h he hk) (K.restrictPreimage_injective hi) hc hd
    (SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective)

end Coordinates

end TopologyByExample.BoundaryGerms
