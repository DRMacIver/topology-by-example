/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal

/-!
# A countable dispersion set in a separable generalized ordered space

Open rays in the witnessing order are open in the space. Two distinct points
of a connected set therefore have a nonempty open interval between them.
A point of a dense set in that interval separates the two points if removed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set TopologicalSpace

namespace TopologyByExample

/-- Every separable generalized ordered space has a countable dispersion set. -/
public theorem hasCountableDispersionSet_of_separable_goSpace {X : Type*} [TopologicalSpace X]
    [GeneralizedOrderedSpace X] [SeparableSpace X] : HasCountableDispersionSet X := by
  obtain ⟨o, h⟩ := GeneralizedOrderedSpace.out (X := X)
  obtain ⟨D, hD, hd⟩ := exists_countable_dense X
  refine ⟨D, hD, fun S hs hc ↦ ?_⟩
  have hlt {x y : X} (hx : x ∈ S) (hy : y ∈ S) (hxy : x < y) : False := by
    have hcov : S ⊆ Iio y ∪ Ioi x := fun z _ ↦
      (lt_or_ge z y).imp id fun hz ↦ hxy.trans_le hz
    have ho : IsOpen (Ioo x y) := (SatV2.isOpen_Ioi' h x).inter (SatV2.isOpen_Iio' h y)
    obtain ⟨z, -, hzy, hxz⟩ := hc _ _ (SatV2.isOpen_Iio' h y) (SatV2.isOpen_Ioi' h x)
      hcov ⟨x, hx, hxy⟩ ⟨y, hy, hxy⟩
    obtain ⟨w, hw, hxw, hwy⟩ := hd.exists_mem_open ho ⟨z, hxz, hzy⟩
    have hcut : S ⊆ Iio w ∪ Ioi w := fun a ha ↦
      lt_or_gt_of_ne fun e ↦ hs ha (e.symm ▸ hw)
    obtain ⟨a, -, haw, hwa⟩ := hc _ _ (SatV2.isOpen_Iio' h w) (SatV2.isOpen_Ioi' h w)
      hcut ⟨x, hx, hxw⟩ ⟨y, hy, hwy⟩
    exact lt_asymm haw hwa
  intro x hx y hy
  exact le_antisymm (le_of_not_gt (hlt hy hx)) (le_of_not_gt (hlt hx hy))

end TopologyByExample
