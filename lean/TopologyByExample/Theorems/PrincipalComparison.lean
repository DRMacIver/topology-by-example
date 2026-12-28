/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MayerVietorisComparison
public import Mathlib.Topology.AlexandrovDiscrete
public import TopologyByExample.Theorems.SpecializationContractions

/-!
# Induction over principal opens of an Alexandrov target

A map whose inverse images of principal opens are contractible has the
same property over each open subspace. A property of such maps that
can be checked around every compact subset of the target and passes
from two open sets to their union can be proved on principal opens.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PrincipalComparison

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- All inverse images of principal neighbourhoods are contractible. -/
@[expose] def Fibres (f : C(X, Y)) : Prop :=
  ∀ y : Y, ContractibleSpace {x : X | f x ⤳ y}

/-- The fibre condition passes to restrictions over open sets. -/
theorem restrict {f : C(X, Y)} (h : Fibres f) {S : Set Y} (ho : IsOpen S) :
    Fibres (mvRestriction f (mapsTo_preimage f S)) := by
  intro y
  let W := {x : f ⁻¹' S | mvRestriction f (mapsTo_preimage f S) x ⤳ y}
  have he : Subtype.val '' W = {x : X | f x ⤳ y.val} := by
    ext x
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact IsInducing.subtypeVal.specializes_iff.mpr hz
    intro hx
    have hs : f x ⤳ y.val := hx
    exact ⟨⟨x, hs.mem_open ho y.property⟩, IsInducing.subtypeVal.specializes_iff.mp hs, rfl⟩
  have e := IsEmbedding.subtypeVal.homeomorphImage W
  exact e.contractibleSpace_iff.mpr (he.symm ▸ h y.val)

/-- To prove a property on maps with contractible principal inverse
images, it suffices to handle the empty case and maps of contractible
spaces, glue across two open sets, and localize around compact sets. -/
theorem induction
    (P : ∀ {A B : Type u} [TopologicalSpace A] [TopologicalSpace B], C(A, B) → Prop)
    (he : ∀ {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
      [IsEmpty B] (f : C(A, B)), P f)
    (hp : ∀ {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
      [ContractibleSpace A] [ContractibleSpace B] (f : C(A, B)), P f)
    (hu : ∀ {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
      [AlexandrovDiscrete B] (f : C(A, B)), Fibres f → ∀ S T : Set B,
      IsOpen S → IsOpen T → S ∪ T = univ → P (mvRestriction f (mapsTo_preimage f S)) →
        P (mvRestriction f (mapsTo_preimage f T)) → P f)
    (hk : ∀ {A B : Type u} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, B)),
      (∀ K : Set B, IsCompact K → ∃ S : Set B, K ⊆ S ∧ P (mvRestriction f (mapsTo_preimage f S))) →
        P f)
    [AlexandrovDiscrete Y] (f : C(X, Y)) (hf : Fibres f) : P f := by
  classical
  have fin (s : Finset Y) : ∀ {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
      [AlexandrovDiscrete B] (g : C(A, B)), Fibres g → ∀ b : s → B,
      (∀ z, ∃ i, z ⤳ b i) → P g := by
    induction s using Finset.induction_on with
    | empty =>
      intro A B _ _ _ g _ b h
      have : IsEmpty B := ⟨fun z ↦ by obtain ⟨i, _⟩ := h z; exact Finset.notMem_empty _ i.property⟩
      exact he g
    | @insert y t _ ih =>
      intro A B _ _ _ g hg b h
      let d := b ⟨y, Finset.mem_insert_self _ _⟩
      let a : t → B := fun i ↦ b ⟨i, Finset.mem_insert_of_mem i.property⟩
      let S := {z : B | z ⤳ d}
      let T := {z : B | ∃ i, z ⤳ a i}
      have ho : IsOpen S := isOpen_iff_forall_specializes.mpr fun _ _ hr hs ↦ hr.trans hs
      have ht : IsOpen T := isOpen_iff_forall_specializes.mpr fun _ _ hr ⟨i, hi⟩ ↦
        ⟨i, hr.trans hi⟩
      refine hu g hg S T ho ht (eq_univ_of_forall fun z ↦ ?_) ?_ ?_
      · obtain ⟨⟨i, hi⟩, hz⟩ := h z
        rcases Finset.mem_insert.mp hi with rfl | h'
        · exact .inl hz
        exact .inr ⟨⟨i, h'⟩, hz⟩
      · have : ContractibleSpace S :=
          SpecializationContractions.contractible_of_extremum ⟨d, specializes_rfl⟩
            (.inl fun z ↦ IsInducing.subtypeVal.specializes_iff.mp z.property)
        have : ContractibleSpace (g ⁻¹' S) := hg d
        exact hp _
      · refine ih _ (restrict hg ht) (fun i ↦ ⟨a i, i, specializes_rfl⟩) fun z ↦ ?_
        obtain ⟨i, hi⟩ := z.property
        exact ⟨i, IsInducing.subtypeVal.specializes_iff.mp hi⟩
  refine hk f fun K hc ↦ ?_
  let W (y : Y) := {z | z ⤳ y}
  have ho (y) : IsOpen (W y) := isOpen_iff_forall_specializes.mpr fun _ _ hs ht ↦ hs.trans ht
  obtain ⟨s, hs⟩ := hc.elim_finite_subcover W ho fun y _ ↦ mem_iUnion.mpr ⟨y, specializes_rfl⟩
  have hu : IsOpen (⋃ i ∈ s, W i) := isOpen_biUnion fun i _ ↦ ho i
  refine ⟨_, hs, fin s _ (restrict hf hu)
    (fun i ↦ ⟨i.val, mem_iUnion₂.mpr ⟨i.val, i.property, specializes_rfl⟩⟩) fun z ↦ ?_⟩
  obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp z.property
  exact ⟨⟨i, hi⟩, IsInducing.subtypeVal.specializes_iff.mp hz⟩

end TopologyByExample.PrincipalComparison
