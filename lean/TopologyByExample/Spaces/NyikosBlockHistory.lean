/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosBlockCarriers
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Connectedness

/-!
# Coherent topology before the next ordinal block

Completed earlier blocks, with their actual inclusion maps, determine the
initial topology used at the next step of the Nyikos recursion. This applies at
successor and limit indices alike; no different topology is silently assigned
to an earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

/-- The coherent completed stages strictly before a specified block. -/
structure History (a : OmegaOne) where
  /-- The topology already chosen through each earlier block. -/
  topology : ∀ b : Iio a, TopologicalSpace (Through b.val)
  coherent : ∀ (b c : Iio a) (h : b ≤ c),
    @IsOpenEmbedding (Through b.val) (Through c.val) (topology b) (topology c)
      (throughInclusion h)

namespace History

variable {a : OmegaOne} (H : History a)

/-- A completed earlier stage with its specified topology. -/
def Stage (_H : History a) (b : Iio a) := Through b.val

instance (b : Iio a) : TopologicalSpace (H.Stage b) := H.topology b

/-- The earlier completed stage as a subset of the carrier before the next block. -/
def stageSet (_H : History a) (b : Iio a) : Set (Before a) := {x | x.val.1 ≤ b.val}

/-- The nested-subtype description has exactly the earlier stage's carrier. -/
def stageEquiv (b : Iio a) : H.stageSet b ≃ H.Stage b where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, x.property.trans_lt b.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- The coherent open-union data associated to the previous blocks. -/
def unionData : CoherentOpenUnion.Data (Before a) (Iio a) where
  stage := H.stageSet
  monotone := by
    intro b c h x hx
    change x.val.1 ≤ b.val at hx
    change x.val.1 ≤ c.val
    exact hx.trans h
  cover := by
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    refine ⟨⟨x.val.1, x.property⟩, ?_⟩
    change x.val.1 ≤ x.val.1
    exact le_rfl
  topology b := TopologicalSpace.induced (H.stageEquiv b) inferInstance
  openEmbedding b c h := by
    let Tb : TopologicalSpace (H.stageSet b) :=
      TopologicalSpace.induced (H.stageEquiv b) inferInstance
    let Tc : TopologicalSpace (H.stageSet c) :=
      TopologicalSpace.induced (H.stageEquiv c) inferInstance
    let eb : H.stageSet b ≃ₜ H.Stage b :=
      (H.stageEquiv b).toHomeomorphOfIsInducing ⟨rfl⟩
    let ec : H.stageSet c ≃ₜ H.Stage c :=
      (H.stageEquiv c).toHomeomorphOfIsInducing ⟨rfl⟩
    have hbc : IsOpenEmbedding (show H.Stage b → H.Stage c from throughInclusion h) :=
      H.coherent b c h
    exact ec.isOpenEmbedding.of_comp _ (hbc.comp eb.isOpenEmbedding)

/-- The topology on the carrier before the next block. -/
def Space (_H : History a) := Before a

instance : TopologicalSpace H.Space := inferInstanceAs (TopologicalSpace H.unionData.Space)

/-- Every earlier completed stage is homeomorphic to its stage in the union data. -/
def stageHomeomorph (b : Iio a) : H.unionData.Stage b ≃ₜ H.Stage b :=
  (show H.unionData.Stage b ≃ H.Stage b from H.stageEquiv b).toHomeomorphOfIsInducing ⟨rfl⟩

/-- The actual earlier-stage inclusion into the topology before the next block. -/
def inclusion (b : Iio a) : H.Stage b → H.Space := beforeInclusion b.property

/-- Every earlier topology is retained as an open subspace. -/
theorem isOpenEmbedding_inclusion (b : Iio a) : IsOpenEmbedding (H.inclusion b) := by
  change IsOpenEmbedding (H.unionData.inclusion b ∘ (H.stageHomeomorph b).symm)
  exact (H.unionData.isOpenEmbedding_inclusion b).comp (H.stageHomeomorph b).symm.isOpenEmbedding

/-- A set before the next block is open precisely when all its earlier traces are open. -/
theorem isOpen_iff (U : Set H.Space) : IsOpen U ↔ ∀ b, IsOpen (H.inclusion b ⁻¹' U) := by
  refine (H.unionData.isOpen_iff (U : Set H.unionData.Space)).trans ?_
  apply forall_congr'
  intro b
  exact ((H.stageHomeomorph b).symm.isOpen_preimage).symm

/-- To check openness it suffices to check all completed stages after any fixed earlier one. -/
theorem isOpen_of_eventually_isOpen (b : Iio a) {U : Set H.Space}
    (hU : ∀ c : Iio a, b ≤ c → IsOpen (H.inclusion c ⁻¹' U)) : IsOpen U := by
  apply (H.isOpen_iff U).2
  intro c
  rcases le_total b c with h | h
  · exact hU c h
  · have hcb : IsOpenEmbedding (show H.Stage c → H.Stage b from throughInclusion h) :=
      H.coherent c b h
    exact (hU b le_rfl).preimage hcb.continuous

/-- Closedness is likewise preserved when every sufficiently late stage has closed trace. -/
theorem isClosed_of_eventually_isClosed (b : Iio a) {F : Set H.Space}
    (hF : ∀ c : Iio a, b ≤ c → IsClosed (H.inclusion c ⁻¹' F)) : IsClosed F := by
  rw [← isOpen_compl_iff]
  exact H.isOpen_of_eventually_isOpen b (fun c hc ↦ (hF c hc).isOpen_compl)

/-- First countability of all earlier completed stages passes to the current carrier. -/
instance [∀ b, FirstCountableTopology (H.Stage b)] : FirstCountableTopology H.Space := by
  let (b : Iio a) : FirstCountableTopology (H.unionData.Stage b) :=
    (H.stageHomeomorph b).isEmbedding.firstCountableTopology
  exact inferInstanceAs (FirstCountableTopology H.unionData.Space)

/-- Hausdorffness of all earlier completed stages passes to the current carrier. -/
instance [∀ b, T2Space (H.Stage b)] : T2Space H.Space := by
  let (b : Iio a) : T2Space (H.unionData.Stage b) :=
    (H.stageHomeomorph b).isEmbedding.t2Space
  exact inferInstanceAs (T2Space H.unionData.Space)

/-- Compact neighbourhoods from earlier stages remain compact neighbourhoods. -/
instance [∀ b, T2Space (H.Stage b)] [∀ b, WeaklyLocallyCompactSpace (H.Stage b)] :
    LocallyCompactSpace H.Space := by
  let (b : Iio a) : T2Space (H.unionData.Stage b) :=
    (H.stageHomeomorph b).isEmbedding.t2Space
  let (b : Iio a) : LocallyCompactSpace (H.unionData.Stage b) :=
    (H.stageHomeomorph b).isOpenEmbedding.locallyCompactSpace
  exact inferInstanceAs (LocallyCompactSpace H.unionData.Space)

/-- Zero-dimensionality passes through the exact earlier-stage identifications. -/
instance [∀ b, T2Space (H.Stage b)] [∀ b, WeaklyLocallyCompactSpace (H.Stage b)]
    [∀ b, ZeroDimensionalSpace (H.Stage b)] : ZeroDimensionalSpace H.Space := by
  let (b : Iio a) : T2Space (H.unionData.Stage b) :=
    (H.stageHomeomorph b).isEmbedding.t2Space
  let (b : Iio a) : LocallyCompactSpace (H.unionData.Stage b) :=
    (H.stageHomeomorph b).isOpenEmbedding.locallyCompactSpace
  let (b : Iio a) : ZeroDimensionalSpace (H.unionData.Stage b) :=
    zeroDimensionalSpace_of_isInducing (H.stageHomeomorph b).isInducing
  exact inferInstanceAs (ZeroDimensionalSpace H.unionData.Space)

end History

end TopologyByExample.NyikosDowker
