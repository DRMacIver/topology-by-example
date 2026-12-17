/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PathlessStage
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.TinyBundle019
public import TopologyByExample.Theorems.TinyBundle028
public import TopologyByExample.Spaces.CompactHausdorffBatch12SuslinFedorchuk77
public import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants

/-!
# Cubes of pathless continua

A metrizable stage would be path connected. Šneider's diagonal criterion and
Katětov's product obstruction therefore rule out complete normality of its cube
when all paths are constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Pathless

/-- All three projections of a path in the cube are constant. -/
theorem cube_totallyPathDisconnected (X : Stage) (h : TotallyPathDisconnectedSpace X) :
    TotallyPathDisconnectedSpace (X × X × X) := by
  constructor
  intro x y p
  exact Prod.ext (h.eq_of_joined _ _ (p.map continuous_fst))
    (Prod.ext (h.eq_of_joined _ _ (p.map (continuous_fst.comp continuous_snd)))
      (h.eq_of_joined _ _ (p.map (continuous_snd.comp continuous_snd))))

/-- A metrizable stage would be a locally path connected continuum. -/
theorem not_metrizable (X : Stage) (h : TotallyPathDisconnectedSpace X) :
    ¬ MetrizableSpace X := by
  intro hm
  let := metrizableSpaceMetric X
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  obtain ⟨x,y,hxy⟩ := exists_pair_ne X
  exact hxy (h.eq_of_joined _ _ (PathConnectedSpace.joined x y))

/-- A pathless stage has a square which is not
perfectly normal, so its cube cannot be completely normal. -/
theorem cube_not_completelyNormal (X : Stage) (h : TotallyPathDisconnectedSpace X) :
    ¬ CompletelyNormalSpace (X × X × X) := by
  apply not_completelyNormalSpace_prod_of_firstCountable_left
    (CompactHausdorff.compact_t2_not_metrizable_prod_not_perfectlyNormal
      (not_metrizable X h))
  intro hd
  obtain ⟨x,y,hxy⟩ := exists_pair_ne X
  have he := (show IsClopen ({y} : Set X) from
    ⟨isClosed_singleton,isOpen_discrete _⟩).eq_univ (singleton_nonempty y)
  exact hxy (show x ∈ ({y} : Set X) from he.symm ▸ mem_univ x)

end TopologyByExample.Pathless
