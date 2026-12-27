/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnstablePointRelative
public import TopologyByExample.Theorems.UnstablePointDimension
public import TopologyByExample.Theorems.UnstablePointLocalMenger
import TopologyByExample.Theorems.MengerHomotopy

/-!
# Sources for which point removal preserves relative homotopy classes

For Menger sources, and for sources mapping properly into paracompact
normal spaces with property C, homotopical instability gives the
required deformation of each cylinder map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.UnstablePoint

open scoped unitInterval

variable {X Y : Type*} [MetricSpace X] [TopologicalSpace Y] {a : X}

open CoverGames

/-- A Menger source allows avoidance for maps of the cylinder. -/
theorem SmallPushes.cylinder_of_menger (h : SmallPushes a)
    (hm : Wins .point .fin .sequence Y) : AvoidsOnCylinder a Y := by
  intro f
  have hw : Wins .point .fin .sequence ↥(univ : Set (Y × I)) :=
    (wins_iff (Homeomorph.Set.univ _)).mpr hm.prod_compact
  obtain ⟨G, hg, h₀, -, hp⟩ := h.instantOn_of_menger f.continuous isOpen_univ
    (mem_univ _) (subset_univ _) hw
  exact ⟨⟨G, hg⟩, h₀, hp⟩

/-- A metrizable contractible space with homotopically unstable point
and Menger puncture has contractible puncture. -/
theorem SmallPushes.contractible_of_menger_compl [ContractibleSpace X] (h : SmallPushes a)
    [Nonempty (Punctured a)] (hm : Wins .point .fin .sequence (Punctured a)) :
    ContractibleSpace (Punctured a) :=
  (contractible_iff_id_nullhomotopic _).mpr
    ((h.cylinder_of_menger hm).nullhomotopic (ContinuousMap.id _))

variable {Z : Type*} [TopologicalSpace Z] [ParacompactSpace Z] [NormalSpace Z]

/-- The cylinder projection is proper. Thus the proper map criterion
applies to the entire cylinder over the given source. -/
theorem SmallPushes.cylinder_of_proper_propertyC (h : SmallPushes a)
    (hc : HasPropertyC Z) {p : Y → Z} (hp : IsProperMap p) : AvoidsOnCylinder a Y := by
  intro f
  obtain ⟨G, hg, h₀, -, hn⟩ := h.instantOn_of_proper_propertyC hc
    (hp.comp isProperMap_fst_of_compactSpace) f.continuous univ_mem
  exact ⟨⟨G, hg⟩, h₀, hn⟩

/-- A puncture mapping properly to a normal paracompact space with
property C is contractible under the same hypotheses on the point. -/
theorem SmallPushes.contractible_of_proper_compl [ContractibleSpace X] (h : SmallPushes a)
    [Nonempty (Punctured a)] (hc : HasPropertyC Z) {p : Punctured a → Z} (hp : IsProperMap p) :
    ContractibleSpace (Punctured a) :=
  (contractible_iff_id_nullhomotopic _).mpr
    ((h.cylinder_of_proper_propertyC hc hp).nullhomotopic (ContinuousMap.id _))

/-- If a small push cannot be made instantaneous there is no Menger
neighbourhood of the point. -/
theorem SmallPushes.no_menger_nhds (h : SmallPushes a) (ha : ¬InstantPush a)
    {K : Set X} (hk : K ∈ 𝓝 a) : ¬Wins .point .fin .sequence K :=
  fun hm ↦ ha ((smallPushes_iff_instantPush_of_menger hk hm).mp h)

/-- An obstruction to instantaneous avoidance rules out every proper map from
any neighbourhood to a normal paracompact space with property C. -/
theorem SmallPushes.no_proper_propertyC_nhds (h : SmallPushes a) (ha : ¬InstantPush a)
    {K : Set X} (hk : K ∈ 𝓝 a) (hc : HasPropertyC Z) (p : K → Z) : ¬IsProperMap p :=
  fun hp ↦ ha ((smallPushes_iff_instantPush_of_proper_propertyC hk hc hp).mp h)

end TopologyByExample.UnstablePoint
