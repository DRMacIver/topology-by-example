/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalModels
public import TopologyByExample.Theorems.ArtinianConstructions

/-!
# Ordinals with indiscrete fibres

Replace the points of an ordinal with nonempty sets, giving the disjoint
union the topology induced by projection to the lower set topology. These
are precisely the hereditarily connected Artinian spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

universe u

/-- Replace each point of a lower ordinal by a set of indistinguishable points. -/
def OrdinalFibres {a : Ordinal.{u}} (F : LowerOrdinal a → Type u) : Type u := Σ i, F i

namespace OrdinalFibres

variable {a : Ordinal.{u}} {F : LowerOrdinal a → Type u}

/-- The ordinal index of a point. -/
def index (x : OrdinalFibres F) : LowerOrdinal a := x.1

/-- A point of the fibre at level `i`. -/
def point (i : LowerOrdinal a) (x : F i) : OrdinalFibres F := ⟨i, x⟩

@[simp] theorem index_point {i : LowerOrdinal a} (x : F i) : index (point i x) = i := rfl

/-- The copy of each fibre in the space is injective. -/
theorem point_injective (i : LowerOrdinal a) : Function.Injective (point (F := F) i) :=
  fun _ _ h ↦ eq_of_heq (Sigma.mk.inj h).2

/-- This equivalence identifies a level with the given type for that level. -/
noncomputable def fibreEquiv (i : LowerOrdinal a) : F i ≃ {x : OrdinalFibres F // index x = i} :=
  Equiv.ofBijective (fun v ↦ ⟨point i v, rfl⟩) (by
    refine ⟨fun _ _ he ↦ point_injective i (congrArg Subtype.val he), ?_⟩
    rintro ⟨⟨j, v⟩, h⟩
    change j = i at h
    subst j
    exact ⟨v, rfl⟩)

noncomputable instance : TopologicalSpace (OrdinalFibres F) := induced index inferInstance

/-- The projection induces the topology. -/
theorem inducing : IsInducing (index (F := F)) := ⟨rfl⟩

instance : ArtinianSpace (OrdinalFibres F) := ArtinianSpace.of_isInducing inducing

instance : HereditarilyConnectedSpace (OrdinalFibres F) :=
  ⟨fun _ ↦ inducing.isPreconnected_image.mp (HereditarilyConnectedSpace.isPreconnected _)⟩

/-- A point specialises to all points at its level and above. -/
theorem specializes_iff {x y : OrdinalFibres F} : x ⤳ y ↔ index x ≤ index y :=
  inducing.specializes_iff.symm.trans Topology.IsLowerSet.specializes_iff_le

/-- The indistinguishability classes are the fibres of the projection. -/
theorem inseparable_iff {x y : OrdinalFibres F} : Inseparable x y ↔ index x = index y :=
  inducing.inseparable_iff.symm.trans inseparable_iff_eq

/-- The space is T₀ precisely when no fibre contains two different points. -/
theorem t0_iff : T0Space (OrdinalFibres F) ↔ ∀ i, Subsingleton (F i) := by
  constructor
  · intro h i
    exact ⟨fun x y ↦ point_injective i
      ((inseparable_iff.mpr (show index (point i x) = index (point i y) from rfl)).eq)⟩
  · intro h
    apply (t0Space_iff_inseparable _).mpr
    rintro ⟨i, x⟩ ⟨j, y⟩ he
    obtain rfl : i = j := inseparable_iff.mp he
    exact congrArg (point i) (Subsingleton.elim x y)

/-- The segment up to and including a level. -/
noncomputable def segment (F : LowerOrdinal a → Type u) (i : LowerOrdinal a) :
    Set (OrdinalFibres F) :=
  index ⁻¹' Iic i

/-- Every principal segment is open. -/
theorem isOpen_segment (i : LowerOrdinal a) : IsOpen (segment F i) :=
  (Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr (IsLowerSet.Iic i)).preimage inducing.continuous

/-- The principal segment through a point is its smallest neighbourhood. -/
theorem segment_eq_nhdsKer (x : OrdinalFibres F) : segment F (index x) = nhdsKer {x} := by
  ext y
  rw [mem_nhdsKer_singleton, specializes_iff]
  rfl

/-- A set is a neighbourhood precisely when it contains the entire principal segment. -/
theorem mem_nhds_iff {x : OrdinalFibres F} {s : Set (OrdinalFibres F)} :
    s ∈ 𝓝 x ↔ segment F (index x) ⊆ s := by
  have : AlexandrovDiscrete (OrdinalFibres F) := ArtinianSpace.alexandrov
  rw [segment_eq_nhdsKer, nhdsKer_singleton_subset_iff_mem_nhds]

/-- Each level carries the indiscrete topology. -/
theorem indiscrete_level (i : LowerOrdinal a) :
    IndiscreteTopology {x : OrdinalFibres F // index x = i} :=
  IndiscreteTopology.of_forall_inseparable fun x y ↦ (subtype_inseparable_iff x y).mpr
    (inseparable_iff.mpr (x.property.trans y.property.symm))

/-- Every point of a level comes from the given fibre. -/
theorem range_point (i : LowerOrdinal a) :
    range (point (F := F) i) = {x | index x = i} := by
  refine Subset.antisymm (range_subset_iff.mpr fun _ ↦ rfl) ?_
  rintro ⟨j, y⟩ h
  obtain rfl : j = i := h
  exact ⟨y, rfl⟩

/-- The cardinality is the sum of all fibre sizes. -/
theorem cardinality (F : LowerOrdinal a → Type u) :
    #(OrdinalFibres F) = Cardinal.sum fun i ↦ #(F i) := mk_sigma F

section Nonempty

variable [∀ i, Nonempty (F i)]

/-- The projection is onto when all fibres are inhabited. -/
theorem surjective : Function.Surjective (index (F := F)) :=
  fun i ↦ ⟨point i (Classical.arbitrary (F i)), rfl⟩

/-- A choice of one point per level. -/
noncomputable def representative (F : LowerOrdinal a → Type u) [∀ i, Nonempty (F i)]
    (i : LowerOrdinal a) : OrdinalFibres F := point i (Classical.arbitrary (F i))

@[simp] theorem index_representative (i : LowerOrdinal a) :
    index (representative F i) = i := rfl

/-- Choosing one point per level gives a continuous section. -/
theorem continuous_representative : Continuous (representative F) :=
  inducing.continuous_iff.mpr continuous_id

/-- Collapsing the fibres gives exactly the original lower ordinal. -/
noncomputable def quotientHomeomorph :
    SeparationQuotient (OrdinalFibres F) ≃ₜ LowerOrdinal a where
  toFun := SeparationQuotient.lift index fun _ _ ↦ inseparable_iff.mp
  invFun := SeparationQuotient.mk ∘ representative F
  left_inv := by
    intro q
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk q
    exact SeparationQuotient.mk_eq_mk.mpr (inseparable_iff.mpr rfl)
  right_inv _ := rfl
  continuous_toFun := SeparationQuotient.continuous_lift inducing.continuous
  continuous_invFun := SeparationQuotient.continuous_mk.comp continuous_representative

/-- Finitely many cofinal levels suffice for compactness. -/
theorem compact_iff : CompactSpace (OrdinalFibres F) ↔ a.cof < ℵ₀ := by
  rw [← LowerOrdinal.compact_iff, ← isCompact_univ_iff, ← isCompact_univ_iff,
    inducing.isCompact_iff, image_univ, surjective.range_eq]

/-- Countably many cofinal levels suffice for the Lindelöf property. -/
theorem lindelof_iff : LindelofSpace (OrdinalFibres F) ↔ a.cof ≤ ℵ₀ := by
  rw [← LowerOrdinal.lindelof_iff, ← isLindelof_univ_iff, ← isLindelof_univ_iff,
    inducing.isLindelof_iff, image_univ, surjective.range_eq]

end Nonempty

/-- Every hereditarily connected Artinian space arises from an ordinal by
replacing its points with nonempty indiscrete fibres. -/
theorem exists_homeomorph (X : Type u) [TopologicalSpace X]
    [ArtinianSpace X] [HereditarilyConnectedSpace X] :
    ∃ (a : Ordinal.{u}) (F : LowerOrdinal a → Type u),
      (∀ i, Nonempty (F i)) ∧ Nonempty (X ≃ₜ OrdinalFibres F) := by
  have : ArtinianSpace (SeparationQuotient X) :=
    ArtinianSpace.separationQuotient_iff.mpr inferInstance
  have : ScatteredSpace (SeparationQuotient X) := ArtinianSpace.scattered
  have : HereditarilyConnectedSpace (SeparationQuotient X) := by
    refine ⟨fun s ↦ ?_⟩
    have h := (HereditarilyConnectedSpace.isPreconnected
      (SeparationQuotient.mk ⁻¹' s)).image _ SeparationQuotient.continuous_mk.continuousOn
    rwa [image_preimage_eq _ SeparationQuotient.surjective_mk] at h
  obtain ⟨b, ⟨e⟩⟩ := LowerOrdinal.exists_homeomorph (SeparationQuotient X)
  let f := e ∘ SeparationQuotient.mk
  have hf : IsInducing f := e.isInducing.comp SeparationQuotient.isInducing_mk
  let G (i : LowerOrdinal b) := {x : X // f x = i}
  let g : X ≃ OrdinalFibres G := (Equiv.sigmaFiberEquiv f).symm
  have hg (x : OrdinalFibres G) : f (g.symm x) = index x := x.2.property
  refine ⟨b, G, fun i ↦ ?_, ⟨⟨g, inducing.continuous_iff.mpr hf.continuous, ?_⟩⟩⟩
  · obtain ⟨x, hx⟩ := e.surjective.comp SeparationQuotient.surjective_mk i
    exact ⟨⟨x, hx⟩⟩
  · apply hf.continuous_iff.mpr
    rw [show f ∘ g.invFun = index from funext hg]
    exact inducing.continuous

end OrdinalFibres

end TopologyByExample
