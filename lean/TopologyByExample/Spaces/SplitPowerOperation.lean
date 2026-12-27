/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerOrderTopology
public import TopologyByExample.Spaces.SplitPowerLarge
public import TopologyByExample.Theorems.CWComplexProperties
import Mathlib.Topology.Order.Compact

/-!
# Coordinatewise maxima on split Cantor powers

Use the least element of the compatible compact linear order as
a strict two-sided unit for the binary maximum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

theorem SplitSet.h_space (A : SplitSet) (I : Type) : AdmitsHSpaceStructure (I → A.Point) := by
  obtain ⟨o, ho⟩ := orderable A.Y
  have := A.nontrivial
  obtain ⟨a, ha⟩ := isCompact_univ.exists_isLeast (univ_nonempty : (univ : Set A.Point).Nonempty)
  let : MulOneClass (I → A.Point) :=
    { mul := fun f g i ↦ max (f i) (g i)
      one := fun _ ↦ a
      one_mul := fun f ↦ funext fun i ↦ max_eq_right (ha.2 (mem_univ (f i)))
      mul_one := fun f ↦ funext fun i ↦ max_eq_left (ha.2 (mem_univ (f i))) }
  let : ContinuousMul (I → A.Point) :=
    ⟨continuous_pi fun i ↦ ((continuous_apply i).comp continuous_fst).max
      ((continuous_apply i).comp continuous_snd)⟩
  exact ⟨⟨IsTopologicalGroup.toHSpace (I → A.Point)⟩⟩

end TopologyByExample.SplitPower
