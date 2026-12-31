/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPairCategory

/-!
# Replacing the endpoint of the ordinal pair

On the countable ordinals together with a copy of Y use the final
topology of Y and the copies of the ordinal pair obtained by choosing
one of the points of Y as endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalJoin

/-- The countable ordinals together with the new endpoints. -/
def Point (Y : Type) := OmegaOne ⊕ Y

variable {Y : Type}

/-- A countable ordinal. -/
def base (a : OmegaOne) : Point Y := Sum.inl a

/-- An endpoint in the new copy of Y. -/
def tip (y : Y) : Point Y := Sum.inr y

/-- Collapse all the new points to the original endpoint. -/
def collapse : Point Y → OrdinalPair.Space :=
  Sum.elim OrdinalPair.base fun _ ↦ OrdinalPair.top

/-- A copy of the ordinal pair using one point as its endpoint. -/
def copy (y : Y) (w : OrdinalPair.Space) : Point Y :=
  (show OnePoint OmegaOne from w).elim (tip y) base

theorem tip_inj : Injective (tip (Y := Y)) := Sum.inr_injective

theorem cases_point (z : Point Y) : (∃ a, z = base a) ∨ ∃ y, z = tip y := by
  change OmegaOne ⊕ Y at z
  rcases z with a | y
  · exact .inl ⟨a, rfl⟩
  exact .inr ⟨y, rfl⟩

theorem left (y : Y) : LeftInverse collapse (copy y) := by
  intro w
  rcases OrdinalPair.cases w with rfl | ⟨a, rfl⟩ <;> rfl

instance : Nonempty (Point Y) := ⟨base ⊥⟩
instance : Infinite (Point Y) := Infinite.of_injective (base (Y := Y)) Sum.inl_injective

variable [TopologicalSpace Y]

instance : TopologicalSpace (Point Y) where
  IsOpen U := IsOpen (tip ⁻¹' U) ∧ ∀ y, IsOpen (copy y ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, fun y ↦ (h.2 y).inter (k.2 y)⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    intro y
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ (h U hu).2 y

theorem closed_iff {A : Set (Point Y)} :
    IsClosed A ↔ IsClosed (tip ⁻¹' A) ∧ ∀ y, IsClosed (copy y ⁻¹' A) := by
  have he (U : Set (Point Y)) :
      IsOpen U ↔ IsOpen (tip ⁻¹' U) ∧ ∀ y, IsOpen (copy y ⁻¹' U) := Iff.rfl
  simp only [← isOpen_compl_iff, he, preimage_compl]

theorem tip_continuous : Continuous (tip (Y := Y)) :=
  continuous_def.mpr fun _ h ↦ h.1

theorem copy_continuous (y : Y) : Continuous (copy y) :=
  continuous_def.mpr fun _ h ↦ h.2 y

theorem collapse_continuous : Continuous (collapse (Y := Y)) := by
  refine continuous_def.mpr fun U hu ↦ ⟨hu.preimage (continuous_const (X := Y)
    (y := OrdinalPair.top)), fun y ↦ ?_⟩
  rw [← preimage_comp, (left y).comp_eq_id]
  exact hu

theorem copy_embedding (y : Y) : IsEmbedding (copy y) :=
  (left y).isEmbedding collapse_continuous (copy_continuous y)

theorem closed_tips {S : Set Y} (hs : IsClosed S) : IsClosed (tip '' S) := by
  refine closed_iff.mpr ⟨?_, ?_⟩
  · rw [preimage_image_eq _ tip_inj]
    exact hs
  intro y
  refine ((finite_singleton OrdinalPair.top).subset ?_).isClosed
  intro z hz
  rcases OrdinalPair.cases z with rfl | ⟨a, rfl⟩
  · rfl
  obtain ⟨w, -, he⟩ := hz
  exact (Sum.inr_ne_inl he).elim

theorem tip_embedding : IsEmbedding (tip (Y := Y)) := by
  refine ⟨isInducing_iff_nhds.mpr fun y ↦ le_antisymm
    (tendsto_iff_comap.mp (tip_continuous.tendsto y)) (fun U hu ↦ ?_), tip_inj⟩
  obtain ⟨V, hv, ho, hy⟩ := mem_nhds_iff.mp hu
  refine Filter.mem_comap.mpr ⟨(tip '' Vᶜ)ᶜ, (closed_tips ho.isClosed_compl).isOpen_compl.mem_nhds
    ?_, ?_⟩
  · rintro ⟨z, hz, he⟩
    exact hz (tip_inj he ▸ hy)
  exact fun z hz ↦ hv (by_contra fun hn ↦ hz (mem_image_of_mem _ hn))

instance [T1Space Y] : T1Space (Point Y) where
  t1 z := closed_iff.mpr ⟨((finite_singleton z).preimage tip_inj.injOn).isClosed, fun y ↦
    ((finite_singleton z).preimage (left y).injective.injOn).isClosed⟩

end TopologyByExample.OrdinalJoin
