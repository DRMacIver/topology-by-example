/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Equiv
public import TopologyByExample.Theorems.SpecializationContractions

/-!
# Two open mapping cylinders joined along their common domain

For a map from Y to X take two copies of X and one of Y. An open set
meeting either copy of X must contain all points of Y mapping into that
trace. Each side retracts to its copy of X by specialisation, and their
intersection is homeomorphic to Y.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenDouble

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (f : C(Y, X))

/-- Two copies of the target joined by a single copy of the domain. -/
structure Space (f : C(Y, X)) where
  /-- A point on one of the two copies or on their common bridge. -/
  val : (Bool × X) ⊕ Y

/-- Inclusion of one copy of the target. -/
def copy (i : Bool) (x : X) : Space f := ⟨.inl (i, x)⟩

/-- Inclusion of the common domain. -/
def bridge (y : Y) : Space f := ⟨.inr y⟩

instance : TopologicalSpace (Space f) where
  IsOpen U := (∀ i, IsOpen (copy f i ⁻¹' U)) ∧ IsOpen (bridge f ⁻¹' U) ∧
    ∀ i y, copy f i (f y) ∈ U → bridge f y ∈ U
  isOpen_univ := by simp
  isOpen_inter U V hU hV := by
    refine ⟨fun i ↦ (hU.1 i).inter (hV.1 i), hU.2.1.inter hV.2.1, ?_⟩
    exact fun i y h ↦ ⟨hU.2.2 i y h.1, hV.2.2 i y h.2⟩
  isOpen_sUnion S hs := by
    refine ⟨fun i ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hs U hU).1 i
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hs U hU).2.1
    · rintro i y ⟨U, hU, hy⟩
      exact ⟨U, hU, (hs U hU).2.2 i y hy⟩

theorem isOpen_iff {U : Set (Space f)} : IsOpen U ↔
    (∀ i, IsOpen (copy f i ⁻¹' U)) ∧ IsOpen (bridge f ⁻¹' U) ∧
      ∀ i y, copy f i (f y) ∈ U → bridge f y ∈ U := Iff.rfl

theorem continuous_copy (i : Bool) : Continuous (copy f i) :=
  continuous_def.mpr fun _ h ↦ h.1 i

theorem bridge_embedding : IsOpenEmbedding (bridge f) := by
  have hi : Function.Injective (bridge f) := fun _ _ h ↦ Sum.inr.inj (congrArg Space.val h)
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.2.1) hi ?_
  intro U hU
  refine ⟨fun i ↦ ?_, ?_, ?_⟩
  · have he : copy f i ⁻¹' (bridge f '' U) = ∅ := by
      apply eq_empty_of_forall_notMem
      rintro x ⟨y, _, h⟩
      cases h
    rw [he]
    exact isOpen_empty
  · rwa [preimage_image_eq _ hi]
  · rintro i y ⟨z, _, h⟩
    cases h

/-- One copy of X together with the bridge. -/
def side (i : Bool) : Set (Space f) :=
  {z | Sum.elim (fun p ↦ p.1 = i) (fun _ ↦ True) z.val}

@[simp] theorem copy_mem_side (i j : Bool) (x : X) :
    copy f i x ∈ side f j ↔ i = j := Iff.rfl

@[simp] theorem bridge_mem_side (i : Bool) (y : Y) : bridge f y ∈ side f i := trivial

theorem open_side (i : Bool) : IsOpen (side f i) := by
  refine ⟨fun j ↦ ?_, ?_, fun _ y _ ↦ bridge_mem_side f i y⟩
  · change IsOpen { _x : X | j = i }
    by_cases h : j = i <;> simp [h]
  · change IsOpen { _y : Y | True }
    simp

theorem union : side f false ∪ side f true = univ := by
  apply eq_univ_of_forall
  rintro ⟨⟨⟨i, x⟩⟩ | y⟩
  · cases i
    · exact .inl rfl
    · exact .inr rfl
  · exact .inl trivial

theorem inter : side f false ∩ side f true = range (bridge f) := by
  ext z
  rcases z with ⟨⟨⟨i, x⟩⟩ | y⟩
  · change i = false ∧ i = true ↔ ∃ y, bridge f y = copy f i x
    simp [bridge, copy]
  · exact iff_of_true ⟨trivial, trivial⟩ ⟨y, rfl⟩

/-- Fold the copies together and apply the given map on the bridge. -/
def fold : C(Space f, X) where
  toFun z := Sum.elim Prod.snd f z.val
  continuous_toFun := continuous_def.mpr fun _ h ↦ ⟨fun _ ↦ h, h.preimage f.continuous,
    fun _ _ hx ↦ hx⟩

@[simp] theorem fold_copy (i : Bool) (x : X) : fold f (copy f i x) = x := rfl

@[simp] theorem fold_bridge (y : Y) : fold f (bridge f y) = f y := rfl

theorem specializes_copy (i : Bool) (z : Space f) (hz : z ∈ side f i) :
    z ⤳ copy f i (fold f z) := by
  rcases z with ⟨⟨⟨j, x⟩⟩ | y⟩
  · change j = i at hz
    subst j
    exact specializes_rfl
  · exact specializes_iff_forall_open.mpr fun _ hU h ↦ hU.2.2 i y h

/-- The section into the target copy is a homotopy inverse to the fold on each side. -/
def sideEquiv (i : Bool) : ContinuousMap.HomotopyEquiv (side f i) X where
  toFun := ⟨fun z ↦ fold f z.val, (fold f).continuous.comp continuous_subtypeVal⟩
  invFun := ⟨fun x ↦ ⟨copy f i x, rfl⟩, (continuous_copy f i).subtype_mk _⟩
  left_inv := .symm <| SpecializationContractions.homotopic_of_specializes fun z ↦
    (subtype_specializes_iff _ _).mpr (specializes_copy f i z.val z.property)
  right_inv := .refl _

/-- The bridge identifies the intersection with the domain. -/
def interHomeomorph : ↥(side f false ∩ side f true) ≃ₜ Y :=
  (Homeomorph.setCongr (inter f)).trans (bridge_embedding f).toIsEmbedding.toHomeomorph.symm

/-- The homotopy equivalence of the intersection with the domain. -/
def interEquiv : ContinuousMap.HomotopyEquiv ↥(side f false ∩ side f true) Y :=
  (interHomeomorph f).toHomotopyEquiv

theorem fold_inter (z : ↥(side f false ∩ side f true)) :
    fold f z.val = f (interEquiv f z) := by
  obtain ⟨y, rfl⟩ := (interHomeomorph f).symm.surjective z
  change f y = f (interHomeomorph f ((interHomeomorph f).symm y))
  rw [Homeomorph.apply_symm_apply]

end TopologyByExample.OpenDouble
