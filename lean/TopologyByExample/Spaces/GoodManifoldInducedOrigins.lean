/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldOrigins
public import TopologyByExample.Spaces.GoodManifoldFibreControl

/-!
# The topology actually induced on the origins

The positive ordinal carrier receives the subspace topology of the literal
origins in a constructed surface. Coinducing its inclusion into the full ordinal
carrier adds zero as an isolated point. Thus the ordinal topology is determined
by the geometric construction, without a second independently chosen topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold.StageData

variable (D : StageData)

/-- Positive indices with the topology induced by their actual origins. -/
def PositiveOrigins (_D : StageData) := PositiveIndex

/-- The literal origin map, before placing any topology on its domain. -/
def literalOrigin (a : D.PositiveOrigins) : D.Space := origin a

instance : TopologicalSpace D.PositiveOrigins :=
  TopologicalSpace.induced D.literalOrigin inferInstance

/-- Different positive indices label different origins. -/
theorem injective_literalOrigin : Function.Injective D.literalOrigin := by
  intro a b h
  exact congrArg Prod.fst (Sum.inr.inj h)

/-- The prescribed positive-origin topology is precisely the subspace topology. -/
theorem isEmbedding_literalOrigin : IsEmbedding D.literalOrigin :=
  ⟨.induced _, D.injective_literalOrigin⟩

/-- The full ordinal carrier with the topology induced on the positive part and isolated zero. -/
def OriginOrdinals (_D : StageData) := Index

instance : LinearOrder D.OriginOrdinals := inferInstanceAs (LinearOrder Index)

/-- Inclusion of the positive indices into the full ordinal carrier. -/
def positiveVal (a : D.PositiveOrigins) : D.OriginOrdinals := a.val

instance : TopologicalSpace D.OriginOrdinals :=
  TopologicalSpace.coinduced D.positiveVal inferInstance

/-- All openness is detected on the positive subspace; zero imposes no extra condition. -/
theorem isOpen_originOrdinals_iff (U : Set D.OriginOrdinals) :
    IsOpen U ↔ IsOpen (D.positiveVal ⁻¹' U) := Iff.rfl

/-- All closedness is likewise detected on the positive subspace. -/
theorem isClosed_originOrdinals_iff (C : Set D.OriginOrdinals) :
    IsClosed C ↔ IsClosed (D.positiveVal ⁻¹' C) := isClosed_coinduced

/-- Inclusion preserves the original positive-origin topology as an open subspace. -/
theorem isOpenEmbedding_positiveVal : IsOpenEmbedding D.positiveVal := by
  have hinj : Function.Injective D.positiveVal := fun _ _ h ↦ Subtype.ext h
  apply IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_coinduced_rng hinj
  intro U hU
  rw [D.isOpen_originOrdinals_iff, hinj.preimage_image]
  exact hU

/-- The inclusion has exactly the positive ordinal range. -/
theorem range_positiveVal : range D.positiveVal = {a : D.OriginOrdinals | zero < (a : Index)} := by
  ext a
  exact ⟨fun ⟨b, hb⟩ ↦ hb ▸ b.property, fun ha ↦ ⟨⟨a, ha⟩, rfl⟩⟩

/-- The added zero is an isolated clopen point. -/
theorem isClopen_originZero : IsClopen ({zero} : Set D.OriginOrdinals) := by
  have he : D.positiveVal ⁻¹' ({zero} : Set D.OriginOrdinals) = ∅ := by
    ext a
    exact ⟨fun h ↦ (ne_of_gt a.property h).elim, False.elim⟩
  exact ⟨(D.isClosed_originOrdinals_iff _).mpr (he ▸ isClosed_empty),
    (D.isOpen_originOrdinals_iff _).mpr (he ▸ isOpen_empty)⟩

/-- Continuous longitude makes every bounded ordinal initial segment clopen. -/
theorem isClopen_originInitial
    (hlongitude : Continuous (fun p : D.Space ↦ longitude p)) (a : Index) :
    IsClopen {b : D.OriginOrdinals | (b : Index) ≤ a} := by
  have hc : Continuous (fun b : D.PositiveOrigins ↦ cut b.val) :=
    hlongitude.comp D.isEmbedding_literalOrigin.continuous
  constructor
  · rw [D.isClosed_originOrdinals_iff]
    have he : D.positiveVal ⁻¹' {b : D.OriginOrdinals | (b : Index) ≤ a} =
        {b : D.PositiveOrigins | cut b.val ≤ cut a} := by
      ext b
      exact strictMono_cut.le_iff_le.symm
    rw [he]
    exact isClosed_le hc continuous_const
  · rw [D.isOpen_originOrdinals_iff]
    have he : D.positiveVal ⁻¹' {b : D.OriginOrdinals | (b : Index) ≤ a} =
        {b : D.PositiveOrigins | cut b.val < cut (next a)} := by
      ext b
      exact (strictMono_cut.lt_iff_lt.trans (lt_next_iff b.val a)).symm
    rw [he]
    exact isOpen_lt hc continuous_const

/-- Every open set of the ordinal topology has an actual ambient open origin trace. -/
theorem exists_open_origin_trace {U : Set D.OriginOrdinals} (hU : IsOpen U) :
    ∃ V : Set D.Space, IsOpen V ∧ D.literalOrigin ⁻¹' V = D.positiveVal ⁻¹' U := by
  exact D.isEmbedding_literalOrigin.isInducing.isOpen_iff.mp
    ((D.isOpen_originOrdinals_iff U).mp hU)

end TopologyByExample.GoodManifold.StageData
