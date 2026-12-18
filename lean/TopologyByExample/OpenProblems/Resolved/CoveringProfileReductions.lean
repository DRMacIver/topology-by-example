/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.HereditaryCovering
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.TinyBundle057

/-!
# Covering properties under hereditary separability

The same space witnesses each side of these equivalences. In the first
four pairs apply the separable covering theorem in every subspace.
The last two pairs use relative compactness of neighbourhoods on the
whole space, so only separability is needed in the auxiliary lemmas.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CoveringProfileReductions

open FrontierMined CompactHausdorff

variable {X : Type} [TopologicalSpace X]

private theorem hereditary [HereditarilySeparableSpace X] [RegularSpace X] :
    HereditarilyParacompactSpace X ↔ HereditarilyLindelofSpace X :=
  ⟨fun _ ↦ hereditarilyLindelofSpace_of_hereditarilySeparableSpace_of_hereditarilyParacompactSpace,
    fun _ ↦ hereditarilyLindelof_regular_hereditarilyParacompact⟩

/-- The regular case. -/
public theorem op7354 : Curated100Frontier7354 ↔ Curated100Frontier7331 := by
  constructor
  · rintro ⟨Y, t, u, v, hn⟩
    exact ⟨Y, t, u, v, (not_congr hereditary).mp hn⟩
  · rintro ⟨Y, t, u, v, hn⟩
    exact ⟨Y, t, u, v, (not_congr hereditary).mpr hn⟩

/-- The completely regular case. -/
public theorem op7365 : Curated100Frontier7365 ↔ Curated100Frontier7352 := by
  constructor
  · rintro ⟨Y, t, u, v, hn⟩
    exact ⟨Y, t, u, v, (not_congr hereditary).mp hn⟩
  · rintro ⟨Y, t, u, v, hn⟩
    exact ⟨Y, t, u, v, (not_congr hereditary).mpr hn⟩

/-- The realcompact case. -/
public theorem op7885 : Curated100Frontier7885 ↔ Curated100Frontier7877 := by
  constructor
  · rintro ⟨Y, t, u, v, hn⟩
    exact ⟨Y, t, u, v, (not_congr hereditary).mp hn⟩
  · rintro ⟨Y, t, u, v, hn⟩
    exact ⟨Y, t, u, v, (not_congr hereditary).mpr hn⟩

/-- The zero-dimensional case. -/
public theorem op8937 : Curated100Frontier8937 ↔ Curated100Frontier8612 := by
  constructor
  · rintro ⟨Y, t, u, v, hn⟩
    exact ⟨Y, t, u, v, (not_congr hereditary).mp hn⟩
  · rintro ⟨Y, t, u, v, hn⟩
    exact ⟨Y, t, u, v, (not_congr hereditary).mpr hn⟩

private theorem meta_iff_para [SeparableSpace X] [LocallyRelativelyCompactSpace X] :
    MetacompactSpace X ↔ ParacompactSpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ inferInstance⟩
  have : LindelofSpace X := lindelofSpace_of_separableSpace_of_metacompactSpace
  have : StronglyParacompactSpace X := SatJ.stronglyParacompact_of_lindelof_lrc
  exact paracompact_of_strong

private theorem sigma_iff_para [SeparableSpace X] [LocallyRelativelyCompactSpace X] :
    SigmaCompactSpace X ↔ ParacompactSpace X := by
  constructor
  · intro h
    have : StronglyParacompactSpace X := SatJ.stronglyParacompact_of_lindelof_lrc
    exact paracompact_of_strong
  · intro h
    have : LindelofSpace X := lindelofSpace_of_separableSpace_of_metacompactSpace
    exact sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace

/-- The metacompact case. -/
public theorem op9864 : Curated100Frontier9864 ↔ Curated100Frontier9244 := by
  constructor
  · rintro ⟨Y, t, u, v, hn⟩
    have : SeparableSpace Y := hereditarilySeparable_separable
    exact ⟨Y, t, u, v, (not_congr meta_iff_para).mp hn⟩
  · rintro ⟨Y, t, u, v, hn⟩
    have : SeparableSpace Y := hereditarilySeparable_separable
    exact ⟨Y, t, u, v, (not_congr meta_iff_para).mpr hn⟩

/-- The σ-compact case. -/
public theorem op9907 : Curated100Frontier9907 ↔ Curated100Frontier9244 := by
  constructor
  · rintro ⟨Y, t, u, v, hn⟩
    have : SeparableSpace Y := hereditarilySeparable_separable
    exact ⟨Y, t, u, v, (not_congr sigma_iff_para).mp hn⟩
  · rintro ⟨Y, t, u, v, hn⟩
    have : SeparableSpace Y := hereditarilySeparable_separable
    exact ⟨Y, t, u, v, (not_congr sigma_iff_para).mpr hn⟩

end TopologyByExample.OpenProblems.Solutions.CoveringProfileReductions
