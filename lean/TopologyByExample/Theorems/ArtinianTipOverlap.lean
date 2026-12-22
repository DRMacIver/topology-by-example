/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTipStems
public import TopologyByExample.Theorems.ArtinianDeformationUnit
public import TopologyByExample.Theorems.ArtinianAttachmentCuts
import TopologyByExample.Theorems.SpecializationContractions

/-!
# The common part below all tips

When each nonclosed point has a greatest predecessor in the common
part, these predecessors give a retraction. For an ultraconnected
common part this contracts the space of nonclosed points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TipProduct

universe u

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y]

open ContinuousMap

/-- The subspace below all closed points. -/
@[expose] def common (Y : Type u) [TopologicalSpace Y] : Set (Base Y) :=
  {y | ∀ t : closedPoints Y, y.val ⤳ t.val}

/-- Each nonclosed point has a greatest predecessor in the common part. -/
@[expose] def HasProjection (Y : Type u) [TopologicalSpace Y] : Prop :=
  ∀ d : Base Y, ∃ c : common Y, c.val ⤳ d ∧ ∀ z : common Y, z.val ⤳ d → z.val ⤳ c.val

variable [ArtinianSpace Y]

/-- The greatest predecessors define a continuous map lying below the identity. -/
theorem projection (h : HasProjection Y) :
    ∃ r : C(Base Y, common Y), ∀ y, (r y).val ⤳ y := by
  choose r hr hm using h
  have : ArtinianSpace (Base Y) := ArtinianSpace.of_isInducing IsInducing.subtypeVal
  have : AlexandrovDiscrete (Base Y) := ArtinianSpace.alexandrov
  refine ⟨⟨r, continuous_def.mpr fun U hu ↦ isOpen_iff_forall_specializes.mpr ?_⟩, hr⟩
  intro y z hy hz
  have hs : r y ⤳ r z :=
    IsInducing.subtypeVal.specializes_iff.mp (hm z (r y) ((hr y).trans hy))
  exact hs.mem_open hu hz

/-- Contract the common part after lowering each point into it. -/
theorem contract [UltraconnectedSpace (common Y)]
    (c : common Y) (h : HasProjection Y) :
    ∃ r : C(Base Y, common Y), (∀ y, (r y).val ⤳ y) ∧
      r.Homotopic (ContinuousMap.const _ c) := by
  obtain ⟨r, hr⟩ := projection h
  have : ArtinianSpace (Base Y) := ArtinianSpace.of_isInducing IsInducing.subtypeVal
  have : ArtinianSpace (common Y) := ArtinianSpace.of_isInducing IsInducing.subtypeVal
  exact ⟨r, hr, (ArtinianSpace.pointed_ultraconnected c).homotopic.comp (.refl r)⟩

/-- The nonclosed subspace is connected when it has an ultraconnected common
part and a greatest common predecessor under every point. -/
theorem connected [UltraconnectedSpace (common Y)] (c : common Y) (h : HasProjection Y) :
    ConnectedSpace (Base Y) := by
  obtain ⟨r, hr, hh⟩ := contract c h
  have hd : (ContinuousMap.id (Base Y)).Homotopic
      ((ContinuousMap.subtypeVal (common Y)).comp r) :=
    (SpecializationContractions.homotopic_of_specializes hr).symm
  have : ContractibleSpace (Base Y) := (contractible_iff_id_nullhomotopic _).mpr
    ⟨c.val, hd.trans ((Homotopic.refl (ContinuousMap.subtypeVal (common Y))).comp hh)⟩
  infer_instance

end TopologyByExample.TipProduct
