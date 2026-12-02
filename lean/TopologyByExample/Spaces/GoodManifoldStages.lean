/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldCarrier
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcSubspaceTools

/-!
# Assembling coherent planar stages

This module specifies the common interface for the transfinite construction and
proves the local and connectedness consequences of an actual coherent family of
plane charts. It makes no existence claim about such a family: the attachment
and countable-limit constructions must supply it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

/-- Actual topologies and plane charts on the fixed stage carriers. -/
structure StageData where
  /-- The constructed topology at each completed stage. -/
  topology : ∀ a : Index, TopologicalSpace (stage a)
  /-- A global plane chart, needed for the following attachment. -/
  chart : ∀ a : Index, @Homeomorph (stage a) (ℝ × ℝ) (topology a) inferInstance
  /-- Earlier stages remain open with their existing topology. -/
  openEmbedding : ∀ a b (h : a ≤ b),
    @IsOpenEmbedding (stage a) (stage b) (topology a) (topology b)
      (fun x ↦ ⟨x.val, monotone_stage h x.property⟩)

namespace StageData

variable (D : StageData)

/-- The supplied stage family as coherent open-union data. -/
def unionData : CoherentOpenUnion.Data Carrier Index where
  stage := stage
  monotone := monotone_stage
  cover := cover_stage
  topology := D.topology
  openEmbedding := D.openEmbedding

/-- The eventual topology is the coherent open union of the actual stages. -/
abbrev Space := D.unionData.Space

/-- A stage with its specified topology. -/
abbrev Stage (a : Index) := D.unionData.Stage a

/-- The specified plane homeomorphism of a stage. -/
def planeChart (a : Index) : D.Stage a ≃ₜ (ℝ × ℝ) := D.chart a

instance stageT2 (a : Index) : T2Space (D.Stage a) :=
  (Homeomorph.t2Space_iff (D.planeChart a)).2 inferInstance

instance stageFirstCountable (a : Index) : FirstCountableTopology (D.Stage a) :=
  (D.planeChart a).isInducing.firstCountableTopology

instance stageLocallyCompact (a : Index) : LocallyCompactSpace (D.Stage a) :=
  (D.planeChart a).isOpenEmbedding.locallyCompactSpace

instance stageLocallyArcConnected (a : Index) : LocallyArcConnectedSpace (D.Stage a) :=
  (Homeomorph.locallyArcConnectedSpace_iff (D.planeChart a)).2
    locallyArcConnectedSpace_of_normedSpace

instance : Nonempty D.Space := by
  let p : D.Stage zero := (D.planeChart zero).symm (0, 0)
  exact ⟨D.unionData.inclusion zero p⟩

/-- Every point has an open neighbourhood homeomorphic to the plane. -/
theorem locallyEuclidean (x : D.Space) :
    ∃ U : Set D.Space, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ (ℝ × ℝ)) := by
  obtain ⟨a, y, rfl⟩ := D.unionData.exists_stage x
  let e := D.unionData.isOpenEmbedding_inclusion a
  exact ⟨range (D.unionData.inclusion a), e.isOpen_range, mem_range_self y,
    ⟨e.isEmbedding.toHomeomorph.symm.trans (D.planeChart a)⟩⟩

/-- Open plane charts give an open arc-connected neighbourhood basis. -/
instance : LocallyArcConnectedSpace D.Space := by
  constructor
  intro x U hU hx
  obtain ⟨a, y, rfl⟩ := D.unionData.exists_stage x
  exact LocallyArcConnectedSpace.exists_open_image
    (D.unionData.isOpenEmbedding_inclusion a) y hU hx

/-- Two points belong to one plane stage and can be joined by an arc there. -/
instance : ArcConnectedSpace D.Space := by
  constructor
  intro x y hxy
  obtain ⟨a, p, q, rfl, rfl⟩ := D.unionData.exists_common_stage x y
  have hpq : p ≠ q := fun h ↦ hxy (congrArg (D.unionData.inclusion a) h)
  let : ArcConnectedSpace (D.Stage a) :=
    (Homeomorph.arcConnectedSpace_iff (D.planeChart a)).2
      arcConnectedSpace_of_real_vector_space
  obtain ⟨c, hc⟩ := ArcConnectedSpace.exists_injective_path p q hpq
  exact ⟨c.map (D.unionData.continuous_inclusion a),
    (D.unionData.isOpenEmbedding_inclusion a).injective.comp hc⟩

/-- The separation and local properties follow before the global normality proof. -/
theorem local_properties :
    T2Space D.Space ∧ FirstCountableTopology D.Space ∧ LocallyCompactSpace D.Space ∧
    ArcConnectedSpace D.Space ∧ LocallyArcConnectedSpace D.Space :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance⟩

end StageData

end TopologyByExample.GoodManifold
